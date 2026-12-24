#!/usr/bin/env python3
"""
Measure how ragged ("zerrupft") Guile package definitions are.

Guile code looks tidy when every line starts to the right of the
parenthesis that encloses it: the eye follows the indentation like an
outline.  A definition looks ragged when

  * lines start left of their parenthesis (usually C, CMake or Python
    code that sits in the Scheme code as a multi-line string),
  * code sits in strings, recognizable by many escaped quotes \\",
  * many substitute* clauses rewrite real code,
  * lines are longer than 78 characters.

Multi-line text in (description ...) and (synopsis ...) is normal in Guix
and does not count.

Usage:

    guix shell python-minimal -- python3 -I zerrupfen.py FILE.scm ...

        Table of all definitions with findings, the most ragged first.

    guix shell python-minimal -- python3 -I zerrupfen.py \\
        --lines ovms FILE.scm ...

        The flagged lines of the definition "ovms", with line number and
        reason.
"""

import argparse
import re
import sys
from dataclasses import dataclass, field
from pathlib import Path


# ---------------------------------------------------------------------------
# Settings
# ---------------------------------------------------------------------------

class Weights:
    """How much each kind of finding adds to the raw score.

    Lines at the left margin disturb the eye most, so they count three
    times.
    """

    LEFT_OF_PARENTHESIS = 3
    CODE_LINE_IN_STRING = 1
    ESCAPED_QUOTE = 2
    SUBSTITUTE_CLAUSE = 1
    LONG_LINE = 2


class Style:
    """The rules of Guix style that the measurement uses."""

    # Longer lines count as too long.
    MAXIMUM_LINE_LENGTH = 78

    # Strings after these fields are prose, not code.
    PROSE_FIELDS = ("description", "synopsis", "G_")

    # The start of a definition: (define name or (define-public name.
    DEFINITION_NAME = re.compile(r"\(define(?:-public)?\s+\(?([^\s()]+)")


# ---------------------------------------------------------------------------
# Data
# ---------------------------------------------------------------------------

@dataclass
class Line:
    """One line of the source, with all we know about it."""

    number: int
    text: str
    # Column of the innermost open parenthesis at the start of the line, or
    # None if no parenthesis is open.
    open_parenthesis_column: int | None
    # Does the line start in the middle of a string?
    starts_in_string: bool
    # Is that string prose (description, synopsis)?
    string_is_prose: bool
    # How many \" are in strings on this line?
    escaped_quotes: int = 0

    @property
    def indentation(self) -> int:
        return len(self.text) - len(self.text.lstrip(" "))

    @property
    def is_blank(self) -> bool:
        return self.text.strip() == ""

    @property
    def is_comment(self) -> bool:
        return self.text.startswith(";")

    def starts_left_of_its_parenthesis(self) -> bool:
        """Does the line start left of the parenthesis that encloses it?

        Closing parentheses at the start of a line and prose do not count.
        """
        if self.is_blank or self.open_parenthesis_column is None:
            return False
        if self.text.lstrip().startswith(")"):
            return False
        if self.starts_in_string and self.string_is_prose:
            return False
        return self.indentation <= self.open_parenthesis_column

    def is_code_in_string(self) -> bool:
        """Does the line start in a string that is not prose?"""
        return self.starts_in_string and not self.string_is_prose

    def substitute_clauses(self) -> int:
        """Clauses such as (("pattern") ...) of substitute*."""
        return self.text.count('(("')

    def is_too_long(self) -> bool:
        return len(self.text) > Style.MAXIMUM_LINE_LENGTH

    def reasons(self) -> list[str]:
        """Why the line is flagged; empty if it is fine."""
        reasons = []
        if self.starts_left_of_its_parenthesis():
            reasons.append("starts left of its parenthesis")
        if self.is_code_in_string():
            reasons.append("code in a multi-line string")
        if self.escaped_quotes:
            reasons.append(f"{self.escaped_quotes}× \\\"")
        if self.substitute_clauses():
            reasons.append("substitute* clause")
        if self.is_too_long():
            reasons.append(f"{len(self.text)} characters long")
        return reasons


@dataclass
class Score:
    """The counts of one definition and the scores computed from them."""

    left_of_parenthesis: int
    code_lines_in_strings: int
    escaped_quotes: int
    substitute_clauses: int
    long_lines: int
    line_count: int

    @property
    def raw(self) -> int:
        return (Weights.LEFT_OF_PARENTHESIS * self.left_of_parenthesis
                + Weights.CODE_LINE_IN_STRING * self.code_lines_in_strings
                + Weights.ESCAPED_QUOTE * self.escaped_quotes
                + Weights.SUBSTITUTE_CLAUSE * self.substitute_clauses
                + Weights.LONG_LINE * self.long_lines)

    @property
    def per_100_lines(self) -> float:
        return 100 * self.raw / max(self.line_count, 1)


@dataclass
class Definition:
    """A top-level definition, such as (define-public ovms ...)."""

    name: str
    file: Path
    lines: list[Line] = field(default_factory=list)

    @property
    def first_line(self) -> int:
        return self.lines[0].number

    @property
    def location(self) -> str:
        return f"{self.file.name}:{self.first_line}"

    def flagged_lines(self) -> list[Line]:
        return [line for line in self.lines if line.reasons()]

    def score(self) -> Score:
        return Score(
            left_of_parenthesis=sum(line.starts_left_of_its_parenthesis()
                                    for line in self.lines),
            code_lines_in_strings=sum(line.is_code_in_string()
                                      for line in self.lines),
            escaped_quotes=sum(line.escaped_quotes for line in self.lines),
            substitute_clauses=sum(line.substitute_clauses()
                                   for line in self.lines),
            long_lines=sum(line.is_too_long() for line in self.lines),
            line_count=len(self.lines),
        )


# ---------------------------------------------------------------------------
# Reading: follow parentheses, strings and comments
# ---------------------------------------------------------------------------

@dataclass
class _ReadingState:
    """What the reader keeps track of from one character to the next."""

    # Columns of the parentheses that are open, the innermost last.
    open_parentheses: list[int] = field(default_factory=list)
    in_string: bool = False
    string_is_prose: bool = False
    # The previous character was a backslash in a string.
    next_character_escaped: bool = False
    # The last line with code, without its comment; a field name such as
    # "description" may be on it.
    previous_code_line: str = ""

    @property
    def innermost_open_parenthesis(self) -> int | None:
        return self.open_parentheses[-1] if self.open_parentheses else None


class Reader:
    """Turns Guile source into lines and definitions."""

    @staticmethod
    def read_lines(source: str) -> list[Line]:
        """Go through the source line by line, character by character.

        Along the way, keep track of which parentheses are open, whether we
        are in a string, and whether that string is prose.  A comment ends
        at the end of its line.
        """
        state = _ReadingState()
        lines = []
        for number, text in enumerate(source.split("\n"), start=1):
            line = Reader._start_line(number, text, state)
            Reader._read_characters(line, state)
            Reader._remember_code_line(line, state)
            lines.append(line)
        return lines

    @staticmethod
    def _start_line(number: int, text: str, state: _ReadingState) -> Line:
        """A new line, with the state in which it starts."""
        return Line(
            number=number,
            text=text,
            open_parenthesis_column=state.innermost_open_parenthesis,
            starts_in_string=state.in_string,
            string_is_prose=state.string_is_prose,
        )

    @staticmethod
    def _read_characters(line: Line, state: _ReadingState) -> None:
        for column, character in enumerate(line.text):
            if state.in_string:
                Reader._read_string_character(character, line, state)
            elif character == ";":
                break  # The rest of the line is a comment.
            else:
                Reader._read_code_character(line.text, column, state)

    @staticmethod
    def _read_string_character(character: str, line: Line,
                               state: _ReadingState) -> None:
        """One character inside a string: find escapes and its end."""
        if state.next_character_escaped:
            state.next_character_escaped = False
            if character == '"':
                line.escaped_quotes += 1
        elif character == "\\":
            state.next_character_escaped = True
        elif character == '"':
            state.in_string = False

    @staticmethod
    def _read_code_character(text: str, column: int,
                             state: _ReadingState) -> None:
        """One character outside strings and comments."""
        character = text[column]
        if character == '"':
            Reader._open_string(text, column, state)
        elif Reader._is_character_literal(text, column):
            pass
        elif character == "(":
            state.open_parentheses.append(column)
        elif character == ")" and state.open_parentheses:
            state.open_parentheses.pop()

    @staticmethod
    def _open_string(text: str, column: int, state: _ReadingState) -> None:
        """A string starts; decide whether it is prose.

        It is prose if the word before it is a field such as
        "description".  The field may also be on the line before.
        """
        state.in_string = True
        before = state.previous_code_line + " " + text[:column]
        state.string_is_prose = (Reader._last_word_before(before)
                                 in Style.PROSE_FIELDS)

    @staticmethod
    def _is_character_literal(text: str, column: int) -> bool:
        """Is this the parenthesis of a character such as #\\( ?"""
        return column > 0 and text[column - 1] == "\\"

    @staticmethod
    def _last_word_before(text: str) -> str:
        """The last word of a text, without opening parentheses."""
        words = text.split()
        return words[-1].lstrip("(") if words else ""

    @staticmethod
    def _remember_code_line(line: Line, state: _ReadingState) -> None:
        if not line.is_blank and not state.in_string:
            state.previous_code_line = line.text.split(";")[0]

    @staticmethod
    def read_definitions(file: Path) -> list[Definition]:
        """Split a file into its top-level definitions."""
        definitions = []
        current = None
        for line in Reader.read_lines(file.read_text()):
            at_top_level = (line.open_parenthesis_column is None
                            and not line.starts_in_string)
            if at_top_level and line.text.startswith("("):
                match = Style.DEFINITION_NAME.match(line.text)
                current = Definition(match.group(1), file) if match else None
                if current:
                    definitions.append(current)
            elif at_top_level and not line.is_blank and not line.is_comment:
                current = None
            if current:
                current.lines.append(line)

        # Blank lines and comments at the end do not belong to it.
        for definition in definitions:
            while definition.lines and (definition.lines[-1].is_blank
                                        or definition.lines[-1].is_comment):
                definition.lines.pop()
        return definitions


# ---------------------------------------------------------------------------
# Output
# ---------------------------------------------------------------------------

class Report:
    """Prints the table or the flagged lines of one definition."""

    COLUMNS = ("Definition", "Location", "Lines", "Left of paren",
               "Code in string", '\\"', "Clauses", "Long",
               "Raw", "Per 100 lines")

    @staticmethod
    def table(definitions: list[Definition]) -> None:
        scored = [(definition, definition.score())
                  for definition in definitions]
        flagged = [(d, s) for d, s in scored if s.raw > 0]
        flagged.sort(key=lambda pair: (pair[1].raw, pair[1].per_100_lines),
                     reverse=True)

        rows = [Report.COLUMNS]
        for definition, score in flagged:
            rows.append((definition.name, definition.location,
                         str(score.line_count),
                         str(score.left_of_parenthesis),
                         str(score.code_lines_in_strings),
                         str(score.escaped_quotes),
                         str(score.substitute_clauses),
                         str(score.long_lines),
                         str(score.raw), f"{score.per_100_lines:.1f}"))
        Report.print_aligned(rows)

        total = sum(score.raw for _, score in scored)
        print(f"\n{len(definitions)} definitions, {len(flagged)} with "
              f"findings, raw score in total {total}.")

    @staticmethod
    def flagged_lines(definitions: list[Definition], name: str) -> None:
        matching = [d for d in definitions if d.name == name]
        if not matching:
            sys.exit(f"No definition named {name!r}.")
        for definition in matching:
            print(f"{definition.name} in {definition.file}:")
            for line in definition.flagged_lines():
                print(f"  {line.number:5}  {line.text.rstrip()[:90]}")
                print(f"         ↑ {', '.join(line.reasons())}")

    @staticmethod
    def print_aligned(rows: list[tuple[str, ...]]) -> None:
        widths = [max(len(row[i]) for row in rows)
                  for i in range(len(rows[0]))]
        for row in rows:
            print("  ".join(value.ljust(width)
                            for value, width in zip(row, widths)))


# ---------------------------------------------------------------------------
# Command line
# ---------------------------------------------------------------------------

def main() -> None:
    parser = argparse.ArgumentParser(
        description="Measure how ragged Guile package definitions are.")
    parser.add_argument("files", nargs="+", type=Path,
                        help="the .scm files")
    parser.add_argument("--lines", metavar="NAME",
                        help="show the flagged lines of this definition "
                             "instead of the table")
    arguments = parser.parse_args()

    definitions = [definition
                   for file in arguments.files
                   for definition in Reader.read_definitions(file)]

    if arguments.lines:
        Report.flagged_lines(definitions, arguments.lines)
    else:
        Report.table(definitions)


if __name__ == "__main__":
    main()
