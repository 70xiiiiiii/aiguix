;;; aiguix --- Guix channel for packages written by or with AI
;;; Copyright © 2026 Goran Vukoman <g@odyss3us.net>
;;;
;;; This file is part of aiguix.
;;;
;;; aiguix is free software; you can redistribute it and/or modify it
;;; under the terms of the GNU General Public License as published by
;;; the Free Software Foundation; either version 3 of the License, or (at
;;; your option) any later version.
;;;
;;; aiguix is distributed in the hope that it will be useful, but
;;; WITHOUT ANY WARRANTY; without even the implied warranty of
;;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;;; GNU General Public License for more details.
;;;
;;; You should have received a copy of the GNU General Public License
;;; along with aiguix.  If not, see <http://www.gnu.org/licenses/>.

(define-module (aiguix packages agents)
  #:use-module (guix packages)
  #:use-module (guix gexp)
  #:use-module (guix git-download)
  #:use-module ((guix licenses) #:prefix license:)
  #:use-module (guix build-system cargo)
  #:use-module (gnu packages cmake)
  #:use-module (gnu packages compression)
  #:use-module (gnu packages glib)
  #:use-module (gnu packages nss)
  #:use-module (gnu packages pkg-config)
  #:use-module (gnu packages regex)
  #:use-module (gnu packages sqlite))

(define-public goose-cli
  (package
    (name "goose-cli")
    (version "1.64.0")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/aaif-goose/goose")
             (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0172flq8p9kq37f2gi7353zxkl62f409nb7wbp9lyv46ynf9dn26"))))
    (build-system cargo-build-system)
    (arguments
     (list
      #:install-source? #f
      ;; Build only the command-line program, not every crate of the
      ;; workspace; oi-kit-local-inference would build llama.cpp.
      #:cargo-build-flags ''("--release" "--package" "goose-cli")
      #:cargo-test-flags ''("--release" "--package" "goose-cli")
      #:cargo-install-paths ''("crates/goose-cli")
      #:phases
      #~(modify-phases %standard-phases
          (add-after 'unpack 'select-features
            (lambda _
              (substitute* "crates/goose-cli/Cargo.toml"
                ;; Running models in-process needs llama.cpp, which the
                ;; crate llama-cpp-sys-2 bundles.
                ;; TODO: Enable it with llama.cpp of Guix.
                (("^    \"local-inference\",\n") "")
                ;; The command 'goose update' replaces the program with a
                ;; release binary; Guix updates it instead.
                (("^    \"update\",\n") ""))
              (substitute* "Cargo.toml"
                ;; Use libdbus of Guix instead of building a bundled one.
                (("(keyring = .*features = )\\[\"vendored\"\\]" _ start)
                 (string-append start "[]"))
                ;; Cargo takes only crates.io from the vendored crates; take
                ;; the vendored cudaforge instead of its Git repository.
                (("^\\[patch\\.crates-io\\]\n") "")
                (("^cudaforge = \\{ git = .*") ""))))
          (add-after 'unpack 'use-system-libraries
            (lambda _
              (setenv "LIBSQLITE3_SYS_USE_PKG_CONFIG" "1")
              (setenv "RUSTONIG_SYSTEM_LIBONIG" "1")
              (setenv "ZSTD_SYS_USE_PKG_CONFIG" "1")))
          (add-before 'check 'set-home
            (lambda _
              (setenv "HOME" "/tmp")))
          (add-after 'install 'install-documentation
            (lambda _
              (let* ((bin (string-append #$output "/bin"))
                     (share (string-append #$output "/share"))
                     (man1 (string-append share "/man/man1")))
                ;; generate_manpages writes the man pages to target/man,
                ;; next to the workspace of CARGO_MANIFEST_DIR.
                (setenv "CARGO_MANIFEST_DIR"
                        (string-append (getcwd) "/crates/goose-cli"))
                (invoke (string-append bin "/generate_manpages"))
                (for-each (lambda (page)
                            (install-file page man1))
                          (find-files "target/man" "\\.1$"))
                (for-each (lambda (shell file)
                            (let ((file (string-append share file)))
                              (mkdir-p (dirname file))
                              (with-output-to-file file
                                (lambda ()
                                  (invoke (string-append bin "/goose")
                                          "completion" shell)))))
                          '("bash" "fish" "zsh")
                          '("/bash-completion/completions/goose"
                            "/fish/vendor_completions.d/goose.fish"
                            "/zsh/site-functions/_goose"))
                ;; Programs for the development of goose.
                (for-each (lambda (program)
                            (delete-file (string-append bin "/" program)))
                          '("generate_manpages"
                            "mcp_conformance_driver"))))))))
    (native-inputs
     (list cmake-minimal
           nss-certs-for-test     ;for the tests that create an HTTP client
           pkg-config))
    (inputs (cons* dbus
                   oniguruma
                   sqlite
                   (list zstd "lib")
                   (cargo-inputs 'goose-cli
                                 #:module '(aiguix packages rust-crates))))
    (home-page "https://goose-docs.ai/")
    (synopsis "AI agent for the terminal")
    (description
     "goose is an AI agent that works on software projects: it reads and
writes files, runs commands and tests, and uses tools of the Model Context
Protocol (MCP).  It works with many model providers, such as Anthropic,
OpenAI, Google, Amazon Bedrock and Ollama, and serves as an agent for other
programs over the Agent Client Protocol (ACP).")
    (license license:asl2.0)))
