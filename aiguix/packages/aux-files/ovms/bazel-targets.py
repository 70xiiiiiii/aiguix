#!/usr/bin/env python3
"""Translate the Bazel build of OpenVINO Model Server into CMake targets.

OVMS builds with Bazel, which Guix lacks.  This script evaluates the BUILD
files below src/ with stub functions, resolves select() for Linux with
MediaPipe and Python, and writes a CMake file with one library per Bazel
target that the given artifacts need:

  ovms_cc_library(ID KIND SOURCES... OPTIONS... DEFINES... LIBS... DEPS...)
  ovms_proto_library(ID PROTOS... GRPC...)
  set(OVMS_ARTIFACT_<NAME> ID...)

Targets with alwayslink become OBJECT libraries, the others static
archives, as Bazel links them.  Dependencies outside src/ are given as
Bazel labels; CMakeLists.txt maps them to packages.

Usage: bazel-targets.py SOURCE-DIR OUTPUT NAME=LABEL...
"""

import glob as globmod
import os
import sys

ROOT = sys.argv[1]
OUTPUT = sys.argv[2]
ARTIFACTS = [arg.split("=", 1) for arg in sys.argv[3:]]

# The configuration of the build: Linux, with MediaPipe and Python, without
# cloud storage, not a fuzzer build.
TRUE_KEYS = {"//:not_disable_mediapipe", "//:disable_cloud"}

targets = {}


class Select:
    def __init__(self, choices):
        self.choices = choices

    def resolve(self):
        for key, value in self.choices.items():
            if key in TRUE_KEYS:
                return value
        return self.choices.get("//conditions:default", [])

    def __add__(self, other):
        return Concat([self, other])

    def __radd__(self, other):
        return Concat([other, self])


class Concat(Select):
    def __init__(self, parts):
        self.parts = parts

    def resolve(self):
        result = []
        for part in self.parts:
            result += resolve(part)
        return result

    def __add__(self, other):
        return Concat(self.parts + [other])

    def __radd__(self, other):
        return Concat([other] + self.parts)


def resolve(value):
    if isinstance(value, Select):
        return resolve(value.resolve())
    if isinstance(value, (list, tuple)):
        result = []
        for item in value:
            result += resolve(item) if isinstance(item, Select) else [item]
        return result
    return value


class Anything:
    """Stands for Starlark values that do not matter here."""

    def __getattr__(self, name):
        return Anything()

    def __call__(self, *args, **kwargs):
        return Anything()

    def __add__(self, other):
        return other

    def __radd__(self, other):
        return other

    def __iter__(self):
        return iter([])


def label(package, name):
    if name.startswith("@ovms//"):
        name = name[len("@ovms"):]
    if name.startswith("@"):
        return name
    if name.startswith("//"):
        if ":" not in name:
            name += ":" + name.rsplit("/", 1)[-1]
        return name
    if name.startswith(":"):
        return "//" + package + name
    return "//" + package + ":" + name


ATTRIBUTES = ("srcs", "hdrs", "deps", "implementation_deps", "provided_by",
              "actual", "copts", "additional_copts", "local_defines",
              "additional_local_defines", "defines", "alwayslink",
              "includes", "linkopts", "additional_linkopts")


def environment(package, constants):
    def rule(kind):
        def define(name=None, **kwargs):
            if name is None:
                return
            target = {"kind": kind, "package": package}
            for attribute in ATTRIBUTES:
                if attribute in kwargs:
                    target[attribute] = resolve(kwargs[attribute])
            targets[label(package, name)] = target
            if kind == "mediapipe_proto_library":
                # The macro adds NAME_cc_proto, without "_proto" in NAME.
                base = name[:-len("_proto")] if name.endswith("_proto") \
                    else name
                targets[label(package, base + "_cc_proto")] = {
                    "kind": "alias", "package": package, "actual": ":" + name}
        return define

    def glob(include, exclude=[], **kwargs):
        base = os.path.join(ROOT, package)

        def expand(patterns):
            return {os.path.relpath(path, base)
                    for pattern in patterns
                    for path in globmod.glob(os.path.join(base, pattern),
                                             recursive=True)}
        return sorted(expand(include) - expand(exclude))

    env = {"select": lambda choices, **kwargs: Select(choices),
           "glob": glob, "load": lambda *args, **kwargs: None,
           "package": lambda **kwargs: None,
           "licenses": lambda *args: None,
           "exports_files": lambda *args, **kwargs: None,
           "Label": lambda name: name,
           "selects": Anything(), "more_selects": Anything(),
           "all_requirements": []}
    for kind in ("cc_library", "ovms_cc_library", "ovms_cc_test_library",
                 "cc_binary", "cc_test", "cc_import", "filegroup", "alias",
                 "cc_shared_library", "runtime_plugin_deps",
                 "mediapipe_proto_library", "cc_proto_library",
                 "proto_library", "cc_grpc_library", "pybind_extension",
                 "py_test", "sh_test", "simple_copy_file", "config_setting"):
        env[kind] = rule(kind)
    env.update(constants)
    return env


def load_constants():
    """Evaluate the constants of common_settings.bzl."""
    env = environment("", {})
    for name in ("native", "attr", "config_common", "DefaultInfo",
                 "CcInfo"):
        env[name] = Anything()
    for name in ("struct", "rule", "provider", "string_flag", "bool_flag"):
        env[name] = Anything()
    with open(os.path.join(ROOT, "common_settings.bzl")) as file:
        exec(compile(file.read(), "common_settings.bzl", "exec"), env)
    return {name: value for name, value in env.items() if name.isupper()}


def load_build_files():
    constants = load_constants()
    pattern = os.path.join(ROOT, "src", "**", "BUILD")
    for path in sorted(globmod.glob(pattern, recursive=True)):
        package = os.path.relpath(os.path.dirname(path), ROOT)
        if package == "src/test" or package.startswith("src/test/"):
            continue
        with open(path) as file:
            exec(compile(file.read(), path, "exec"),
                 environment(package, constants))
    return constants


def is_internal(name):
    return name.startswith("//src")


def file_inputs(target, attribute):
    """Return the files and the labels of ATTRIBUTE of TARGET."""
    files, labels = [], []
    for item in target.get(attribute, []):
        if not isinstance(item, str):
            continue
        if item.startswith(("//", ":", "@")):
            labels.append(label(target["package"], item))
        else:
            files.append(os.path.join(target["package"], item))
    return files, labels


def dependencies(name):
    """Return the direct dependencies of target NAME, as labels."""
    target = targets[name]
    result = []
    for attribute in ("deps", "implementation_deps"):
        result += [label(target["package"], dep)
                   for dep in target.get(attribute, [])]
    for attribute in ("srcs", "hdrs"):
        result += file_inputs(target, attribute)[1]
    if target["kind"] == "alias":
        result.append(label(target["package"], target["actual"]))
    return result


def closure(roots, stop=frozenset()):
    """Return the internal targets and external labels below ROOTS."""
    seen, external = [], []
    stack = list(roots)
    while stack:
        name = stack.pop()
        if name in seen or name in stop or name in external:
            continue
        if not is_internal(name) or name not in targets:
            external.append(name)
            continue
        target = targets[name]
        seen.append(name)
        if target["kind"] == "runtime_plugin_deps":
            # A plugin leaves out what the hosts that load it provide.
            hosts = closure([label(target["package"], host)
                             for host in target.get("provided_by", [])])
            inner = closure([label(target["package"], dep)
                             for dep in target.get("deps", [])],
                            stop | set(hosts[0]) | set(hosts[1]))
            seen += [n for n in inner[0] if n not in seen]
            external += [n for n in inner[1] if n not in external]
            continue
        stack += reversed(dependencies(name))
    return seen, external


def sources(name):
    files = file_inputs(targets[name], "srcs")[0]
    return [f for f in files if f.endswith((".cc", ".cpp", ".c"))]


def protos(name):
    target = targets[name]
    if target["kind"] not in ("proto_library", "mediapipe_proto_library"):
        return []
    return [f for f in file_inputs(target, "srcs")[0]
            if f.endswith(".proto")]


def grpc_protos(names):
    result = set()
    for name in names:
        target = targets[name]
        if target["kind"] == "cc_grpc_library":
            for proto in file_inputs(target, "srcs")[1]:
                result.update(protos(proto))
    return result


def identifier(name):
    return "bz_" + name.lstrip("/").replace("/", "_").replace(":", "__") \
        .replace(".", "_").replace("-", "_").replace("+", "p")


def compile_options(name, constants):
    """Return the options and defines that Bazel uses for NAME."""
    target = targets[name]
    kind = target["kind"]
    ovms_rule = kind in ("ovms_cc_library", "ovms_cc_test_library")
    if "copts" in target:
        options = list(target["copts"])
    elif ovms_rule:
        options = resolve(constants["COMMON_STATIC_LIBS_COPTS"])
    else:
        options = []
    options += target.get("additional_copts", [])
    if "local_defines" in target:
        defines = list(target["local_defines"])
    elif ovms_rule:
        defines = list(constants["COMMON_LOCAL_DEFINES"])
    else:
        defines = []
    defines += target.get("additional_local_defines", [])
    public = target.get("defines", [])
    if ovms_rule and "defines" not in target:
        public = resolve(constants["COMMON_DEFINES"])
    return options, defines, public


def cmake_quote(value):
    return '"' + value.replace("\\", "\\\\").replace('"', '\\"') + '"'


def main():
    constants = load_build_files()
    needed, artifact_lists = [], []
    for artifact, root in ARTIFACTS:
        names, external = closure([root])
        artifact_lists.append((artifact, names, external))
        needed += [n for n in names if n not in needed]

    grpc = grpc_protos(needed)
    lines = ["# Generated by bazel-targets.py from the BUILD files of OVMS.",
             ""]
    libraries = set()
    for name in needed:
        target = targets[name]
        deps = dependencies(name)
        internal = [identifier(d) for d in deps
                    if is_internal(d) and d in targets]
        external = [d for d in deps if not (is_internal(d) and d in targets)]
        proto_files = protos(name)
        if proto_files:
            lines.append("ovms_proto_library(%s\n  PROTOS %s\n  GRPC %s\n"
                         "  DEPS %s)" % (
                             identifier(name), " ".join(proto_files),
                             " ".join(p for p in proto_files if p in grpc),
                             " ".join(internal + [cmake_quote(e)
                                                  for e in external])))
            libraries.add(name)
            continue
        options, defines, public = compile_options(name, constants)
        # Libraries named in the link options, such as -lOpenCL.
        libs = [o[2:] for o in target.get("linkopts", []) +
                target.get("additional_linkopts", [])
                if isinstance(o, str) and o.startswith("-l")]
        kind = "OBJECT" if target.get("alwayslink") or \
            target["kind"] in ("cc_binary", "pybind_extension", "filegroup") \
            else "STATIC"
        lines.append(
            "ovms_cc_library(%s %s\n  SOURCES %s\n  OPTIONS %s\n"
            "  DEFINES %s\n  PUBLIC_DEFINES %s\n  INCLUDES %s\n  LIBS %s\n"
            "  DEPS %s)" % (
                identifier(name), kind, " ".join(sources(name)),
                " ".join(cmake_quote(o) for o in options),
                " ".join(cmake_quote(d) for d in defines),
                " ".join(cmake_quote(d) for d in public),
                " ".join(os.path.join(target["package"], i)
                         for i in target.get("includes", [])),
                " ".join(libs),
                " ".join(internal + [cmake_quote(e) for e in external])))
        libraries.add(name)

    lines.append("")
    for artifact, names, external in artifact_lists:
        lines.append("set(OVMS_ARTIFACT_%s\n  %s)" % (
            artifact, "\n  ".join(identifier(n) for n in names)))
    with open(OUTPUT, "w") as file:
        file.write("\n".join(lines) + "\n")


if __name__ == "__main__":
    main()
