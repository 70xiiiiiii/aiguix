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

;;; Commentary:
;;;
;;; Packages that Guix has in (gnu packages machine-learning).  Packages
;;; with the same name as in Guix are newer versions.  Only those with
;;; trivial changes inherit from the Guix package, which this module
;;; refers to as guix:<name>.
;;;
;;; Code:

(define-module (aiguix packages machine-learning)
  #:use-module (guix packages)
  #:use-module (guix gexp)
  #:use-module (guix download)
  #:use-module (guix git-download)
  #:use-module ((guix licenses) #:prefix license:)
  #:use-module (guix utils)
  #:use-module (guix build-system cargo)
  #:use-module (guix build-system cmake)
  #:use-module (guix build-system copy)
  #:use-module (guix build-system pyproject)
  #:use-module (gnu packages check)
  #:use-module (gnu packages cmake)
  #:use-module ((gnu packages cpp) #:select (abseil-cpp))
  #:use-module ((gnu packages protobuf)
                #:hide (protobuf-static-for-onnxruntime))
  #:use-module ((gnu packages python) #:select (python-minimal-wrapper))
  #:use-module (gnu packages python-build)
  #:use-module (gnu packages python-check)
  #:use-module ((gnu packages python-science)
                #:select (python-scikit-build-core))
  #:use-module ((gnu packages python-web)
                #:select (python-fastapi-minimal
                          python-openai
                          python-starlette
                          python-uvicorn))
  #:use-module (gnu packages python-xyz)
  #:use-module (gnu packages tls)
  #:use-module ((gnu packages machine-learning) #:prefix guix:)
  #:use-module (aiguix packages protobuf)
  #:use-module (aiguix packages python-web))

(define-public onnx
  (package
    (name "onnx")
    (version "1.23.2")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/onnx/onnx")
             (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0nwabhnygiass3hrz0wqr9ndf2npqphv60v86zbb0h979y21d3z6"))
       (patches (list (local-file "patches/onnx-shared-libraries.patch")))))
    (build-system pyproject-build-system)
    (arguments
     (list
      #:configure-flags
      #~(list
         ;; Guix builds protobuf as a shared library only.
         (cons "cmake.define.ONNX_USE_PROTOBUF_SHARED_LIBS" "ON")
         ;; See the patch: one libonnx_proto.so for all users.
         (cons "cmake.define.BUILD_SHARED_LIBS" "ON")
         ;; The Python module finds libonnx.so here.
         (cons "cmake.define.CMAKE_INSTALL_RPATH"
               (string-append #$output "/lib")))
      #:test-flags
      #~(list "--numprocesses"
              (number->string (parallel-job-count))
              ;; test_ops_tested checks which operators the other tests
              ;; of its file have seen, so a file must run in one process.
              "--dist"
              "loadfile"
              "tests")
      #:phases
      #~(modify-phases %standard-phases
          (add-after 'unpack 'skip-model-downloads
            (lambda _
              ;; Some backend tests download models; skip them instead.
              (substitute* "onnx/backend/test/runner/__init__.py"
                (("urlretrieve\\(model_test\\.url, filename\\)")
                 "raise unittest.SkipTest(\"no network access\")"))))
          (add-after 'install 'install-libraries
            (lambda _
              ;; The wheel only holds the Python module.  Also install the
              ;; C++ libraries, their headers and the CMake package files,
              ;; which OpenVINO and ONNX Runtime look for: turn on their
              ;; installation in the existing build tree.
              (invoke "cmake"
                      "-S"
                      "."
                      "-B"
                      ".setuptools-cmake-build"
                      "-DONNX_INSTALL=ON"
                      "-DCMAKE_INSTALL_LIBDIR=lib"
                      (string-append "-DCMAKE_INSTALL_PREFIX="
                                     #$output))
              (invoke "cmake" "--build" ".setuptools-cmake-build")
              (invoke "cmake" "--install" ".setuptools-cmake-build")
              ;; The Python module is already in site-packages.
              (delete-file-recursively (string-append #$output "/onnx"))
              ;; Headers are installed by pattern, which leaves the
              ;; directories without headers behind empty.
              (invoke "find"
                      (string-append #$output "/include")
                      "-type"
                      "d"
                      "-empty"
                      "-delete")))
          (add-before 'check 'set-home
            (lambda _
              (setenv "HOME"
                      (getcwd)))))))
    (native-inputs (list cmake-minimal
                         python-nanobind
                         python-parameterized
                         python-pillow
                         python-pytest
                         python-pytest-xdist
                         python-scikit-build-core))
    (inputs (list abseil-cpp protobuf-6))
    (propagated-inputs (list guix:python-ml-dtypes python-numpy
                             python-protobuf-6 python-typing-extensions))
    (home-page "https://onnx.ai/")
    (synopsis "Open Neural Network Exchange")
    (description
     "@acronym{ONNX, Open Neural Network Exchange} is a format for AI models,
both deep learning and traditional @acronym{ML, machine learning}.  It defines
an extensible computation graph model, as well as definitions of built-in
operators and standard data types.  This package provides the Python module
and the C++ libraries.")
    (license license:asl2.0)))

(define-public onnx-for-onnxruntime
  (package
    (inherit onnx)
    (name "onnx-for-onnxruntime")
    (source
     (origin
       (inherit (package-source onnx))
       ;; The patch of ONNX Runtime for ONNX 1.23.2, which its build would
       ;; apply to the downloaded ONNX; among others, it adds the
       ;; documentation strings for SpaceToDepth and DepthToSpace 28.
       (patches
        (list
         (origin
           (method url-fetch)
           (uri (string-append
                 "https://raw.githubusercontent.com/microsoft/"
                 "onnxruntime/988cc07aed84347a7d9b94583d15c099e6407fb7/"
                 "cmake/patches/onnx/onnx.patch"))
           (file-name "onnx-for-onnxruntime.patch")
           (sha256
            (base32
             "08frz7s4mchm4f8ljx71sw70jjqm15kjq1s0vjvp9sjvp3avmm5p")))))))
    ;; Only the static C++ libraries; the Python module comes from onnx.
    (build-system cmake-build-system)
    (arguments
     (list
      #:tests? #f                       ;they need the schema registration
      #:configure-flags
      #~(list "-DBUILD_SHARED_LIBS=OFF"
              "-DONNX_USE_PROTOBUF_SHARED_LIBS=OFF"
              ;; ONNX Runtime registers the schemas itself.  See
              ;; <https://onnxruntime.ai/docs/build/dependencies.html>.
              "-DONNX_DISABLE_STATIC_REGISTRATION=ON"
              "-DONNX_BUILD_TESTS=OFF"
              "-DONNX_ML=ON"
              "-DONNX_USE_LITE_PROTO=OFF"
              "-DONNX_BUILD_PYTHON=OFF")))
    (native-inputs (list python-minimal-wrapper))
    (inputs (list abseil-cpp protobuf-static-for-onnxruntime))
    (propagated-inputs '())
    (description
     "This variant of ONNX is built as static C++ libraries with schema
registration disabled, for linking into ONNX Runtime.  It should not be used
standalone.")))

(define-public onnx-optimizer
  (package
    (name "onnx-optimizer")
    (version "0.4.2")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/onnx/optimizer")
             (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1srlh5imrsg3w0wn56jkm7g77ci8wbf06fim52s6mq68v15x26jk"))
       (patches (list (local-file
                       "patches/onnx-optimizer-system-libraries.patch")))
       (modules '((guix build utils)))
       ;; The bundled ONNX, protobuf and nanobind.
       (snippet
        '(delete-file-recursively "third_party"))))
    (build-system pyproject-build-system)
    (arguments
     (list
      #:test-flags
      #~(list "--numprocesses"
              (number->string (parallel-job-count)))
      #:phases
      #~(modify-phases %standard-phases
          (add-before 'build 'pass-cmake-arguments
            (lambda _
              ;; setup.py passes these to CMake.  Shared libraries, as
              ;; PyTorch links libonnx_optimizer.so.  setup.py copies the
              ;; Python module from the build tree, so build it with the
              ;; RUNPATH that finds the library once installed.
              (setenv "CMAKE_ARGS"
                      (string-append
                       "-DBUILD_SHARED_LIBS=ON"
                       " -DCMAKE_INSTALL_PREFIX=" #$output
                       " -DCMAKE_INSTALL_LIBDIR=lib"
                       " -DCMAKE_INSTALL_RPATH=" #$output "/lib"
                       " -DCMAKE_BUILD_WITH_INSTALL_RPATH=ON"))))
          (add-after 'install 'install-libraries
            (lambda _
              ;; The wheel only holds the Python module.  Also install the
              ;; C++ libraries, their headers and the CMake package files
              ;; from the build tree of setup.py.
              (invoke "cmake" "--install"
                      (car (find-files "." "^\\.setuptools-cmake-build"
                                       #:directories? #t)))
              ;; Headers are installed by pattern, which leaves the
              ;; directories without headers behind empty.
              (invoke "find"
                      (string-append #$output "/include")
                      "-type"
                      "d"
                      "-empty"
                      "-delete"))))))
    (native-inputs (list cmake-minimal python-nanobind python-pytest
                         python-pytest-xdist python-setuptools))
    (inputs (list abseil-cpp protobuf-6))
    (propagated-inputs (list onnx python-numpy))
    (home-page "https://github.com/onnx/optimizer")
    (synopsis "Library to optimize ONNX models")
    (description
     "This package provides a C++ and Python library for performing arbitrary
optimizations on ONNX models, as well as a growing list of prepackaged
optimization passes.

Not all possible optimizations can be directly implemented on ONNX graphs---
some will need additional backend-specific information---but many can, and the
aim is to provide all such passes along with ONNX so that they can be re-used
with a single function call.")
    (license license:asl2.0)))

(define-public python-accelerate
  (package
    (name "python-accelerate")
    (version "1.15.0")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/huggingface/accelerate")
             (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1760z7wm93gyxl34l5f9aa6nxygc5aa6h3g29v9p4v63j9635h4d"))))
    (build-system pyproject-build-system)
    (arguments
     (list
      #:test-flags
      '(list "tests"
             ;; DeepSpeed is not packaged.
             "--ignore=tests/deepspeed"
             ;; These tests require network access.
             "--deselect=tests/test_cli.py::ModelEstimatorTester")
      #:phases
      #~(modify-phases %standard-phases
          (add-after 'unpack 'prefer-gloo
            (lambda _
              ;; For several processes on the CPU, Accelerate takes MPI
              ;; whenever PyTorch has it, as the PyTorch of Guix does,
              ;; even if the processes are connected with Gloo, as by
              ;; debug_launcher; gathering tensors then fails, as in the
              ;; test test_cpu.  Take Gloo, as with the PyTorch wheels of
              ;; upstream, unless MPI is asked for or mpirun started the
              ;; processes.
              (substitute* "src/accelerate/state.py"
                (("if backend in \\(None, \"mpi\"\\) and")
                 (string-append
                  "if (backend == \"mpi\" or (backend is None and"
                  " get_int_from_env([\"PMI_SIZE\","
                  " \"OMPI_COMM_WORLD_SIZE\", \"MV2_COMM_WORLD_SIZE\"],"
                  " 0) > 0)) and"))))))))
    (propagated-inputs (list python-huggingface-hub
                             python-numpy
                             python-packaging
                             python-psutil
                             python-pytorch
                             python-pyyaml
                             python-safetensors))
    (native-inputs (list openssl ;for torch.compile in the tests
                         python-parameterized
                         python-pytest
                         python-pytest-order
                         python-setuptools
                         python-torchvision
                         python-transformers))
    (home-page "https://github.com/huggingface/accelerate")
    (synopsis "Run PyTorch training on any device configuration")
    (description
     "Accelerate abstracts the boilerplate code related to multi-GPU, TPU and
mixed-precision setups of PyTorch training scripts, so that the same script
runs on a CPU, a single GPU or a distributed setup.  It also provides
utilities for loading big models across devices and offloading their weights,
which libraries such as Transformers use for quantized models.")
    (license license:asl2.0)))

(define-public python-optimum
  (package
    (name "python-optimum")
    (version "2.3.0")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/huggingface/optimum")
             (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "15hl3xzpsiv1dv81mdp57cra29rfwbq9ax62chc5jifahk92h4rl"))))
    (build-system pyproject-build-system)
    (arguments
     (list
      ;; Most tests download models from the Hugging Face Hub, and
      ;; test_register_command writes into the installed package.
      #:test-flags
      #~(list "tests/common"
              "tests/cli/test_cli.py::TestCLI::test_env_commands")
      #:phases
      #~(modify-phases %standard-phases
          (add-after 'unpack 'register-commands-once
            (lambda _
              ;; The namespace of the command modules of backends can be
              ;; found both in a profile and, through the wrapper of
              ;; optimum-cli, in the store; do not register a command twice.
              (substitute* "optimum/commands/optimum_cli.py"
                (("^    commands_to_register = \\[\\]" all)
                 (string-append all "\n    loaded_modules = set()"))
                (("if register_file\\.suffix != \"\\.py\":")
                 (string-append "if (register_file.suffix != \".py\""
                                " or register_file.stem in loaded_modules):"))
                (("^( +)register_module = importlib\\.import_module.*" all
                  indent)
                 (string-append all indent
                                "loaded_modules.add("
                                "register_file.stem)\n"))))))))
    (propagated-inputs (list python-huggingface-hub python-numpy
                             python-packaging python-pytorch
                             python-transformers))
    (native-inputs (list python-parameterized python-pytest
                         python-setuptools))
    (home-page "https://huggingface.co/docs/optimum")
    (synopsis "Hardware optimization extension of Hugging Face Transformers")
    (description
     "Optimum extends Hugging Face Transformers with tools to export,
quantize and optimize models for specific hardware and runtimes.  This package
provides the common base and the @command{optimum-cli} command; backends such
as OpenVINO are provided by separate packages that plug into it.")
    (license license:asl2.0)))

(define-public python-peft
  (package
    (name "python-peft")
    (version "0.22.0")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/huggingface/peft")
             (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0f3jicgny3i99nk01pjm3m3mi6rp010mqz9i784vv4jpciy3is8p"))))
    (build-system pyproject-build-system)
    (arguments
     (list
      #:test-flags
      ;; Most test files load small models from the Hugging Face Hub, or
      ;; import tests/testing_utils.py, which needs Datasets; neither
      ;; works in the build environment (Datasets is not packaged).
      ;; These test files build their models locally; AdaMSS needs
      ;; scikit-learn.  The coverage options of pyproject.toml need
      ;; pytest-cov.
      '(list "--override-ini=addopts="
             "tests/test_adamss_asa.py"
             "tests/test_bdlora.py"
             "tests/test_bufferdict.py"
             "tests/test_deft.py"
             "tests/test_loha.py"
             "tests/test_mapping.py"
             "tests/test_osf.py"
             "tests/test_paca.py"
             "tests/test_velora.py")))
    (propagated-inputs (list python-accelerate
                             python-huggingface-hub
                             python-numpy
                             python-packaging
                             python-psutil
                             python-pytorch
                             python-pyyaml
                             python-safetensors
                             python-tqdm
                             python-transformers))
    (native-inputs (list python-pytest guix:python-scikit-learn
                         python-setuptools))
    (home-page "https://github.com/huggingface/peft")
    (synopsis "Parameter-efficient fine-tuning of PyTorch models")
    (description
     "PEFT (Parameter-Efficient Fine-Tuning) adapts large pretrained models,
such as those of Hugging Face Transformers, to new tasks by training only a
small number of extra parameters, for example low-rank adapters (LoRA),
instead of all weights of the model.  The adapters can be saved and loaded
separately and merged into the base model.")
    (license license:asl2.0)))

(define-public python-pytorch
  (package
    (inherit guix:python-pytorch)
    ;; The ONNX of this channel, and the protobuf it is built with: one
    ;; libprotobuf and one set of ONNX descriptors in a process.
    (inputs (modify-inputs (package-inputs guix:python-pytorch)
              (replace "protobuf" protobuf-6)
              ;; The CMake package of protobuf 6 refers to Abseil.
              (prepend abseil-cpp)))
    (propagated-inputs (modify-inputs (package-propagated-inputs
                                       guix:python-pytorch)
                         (replace "onnx" onnx)
                         (replace "onnx-optimizer" onnx-optimizer)))))

(define-public python-safetensors
  (package
    (inherit guix:python-safetensors)
    (version "0.8.0")
    (source
     (origin
       (inherit (package-source guix:python-safetensors))
       (uri (pypi-uri "safetensors" version))
       (sha256
        (base32 "0gbmkpnvmqib8dxzrkqznz17fzqmc8jnhq35ngcihrlay7hg7fps"))
       (snippet
        #~(begin
            ;; Keep the bindings, the Python sources and the Rust crate
            ;; they are built from; move the bindings to the top.
            (for-each (lambda (file)
                        (unless (member file
                                        '("." ".." "bindings" "py_src"
                                          "safetensors" "PKG-INFO"))
                          (delete-file-recursively file)))
                      (scandir "."))
            (for-each (lambda (file)
                        (unless (member file
                                        '("." ".."))
                          (rename-file (string-append "bindings/python/" file)
                                       file)))
                      (scandir "bindings/python"))
            (substitute* "Cargo.toml"
              (("\\.\\./\\.\\./safetensors")
               "safetensors"))))))
    (inputs (cargo-inputs 'python-safetensors
                          #:module '(aiguix packages rust-crates)))))

(define-public python-torchvision
  (package
    (inherit guix:python-torchvision)
    ;; The python-pytorch of this channel.
    (propagated-inputs (modify-inputs (package-propagated-inputs
                                       guix:python-torchvision)
                         (replace "python-pytorch" python-pytorch)))))

(define-public python-transformers
  (package
    (inherit guix:python-transformers)
    (version "5.15.1")
    (source
     (origin
       (method url-fetch)
       (uri (pypi-uri "transformers" version))
       (sha256
        (base32 "1xw2libx4zsxvgh7g97w3dhmz90yr3yhsngq80nwipbmj2yrdj97"))))
    (arguments
     ;; Missing inputs.
     (list #:test-flags
           '(list "--ignore=tests/test_modeling_tf_common.py"
                  "--ignore=tests/test_modeling_common.py"  ; ImportError
                  "--ignore=tests/test_processing_common.py"  ; ImportError
                  "--ignore=tests/test_configuration_common.py"
                  "--ignore=tests/test_pipeline_mixin.py"
                  "--ignore=tests/test_sequence_feature_extraction_common.py"
                  "--ignore=tests/test_tokenization_mistral_common.py"
                  ;; Relative imports, only usable from the full test suite.
                  "--ignore=tests/test_tokenization_common.py"
                  ;; Imports a CI helper that is not in the release.
                  "--ignore=tests/test_image_processing_common.py"
                  ;; Requires python-accelerate
                  "--ignore=tests/test_training_args.py"
                  ;; Requires network access
                  "--ignore=tests/test_executorch.py")))
    (propagated-inputs
     ;; The "serving" extras of the CLI need plain fastapi, not
     ;; fastapi[standard], which brings in protobuf 3 by phonenumbers.
     (list python-fastapi-minimal
           python-huggingface-hub
           python-numpy
           python-openai
           python-packaging
           python-pydantic
           python-pytorch
           python-pyyaml
           python-regex
           python-rich
           python-safetensors
           python-starlette
           guix:python-tokenizers
           python-tqdm
           python-typer
           python-uvicorn))
    (native-inputs
     (list python-parameterized
           python-pytest
           python-pytest-asyncio
           python-setuptools
           python-torchvision))))

(define-public safetensors-h
  (let ((commit "13c3e315bb99c3c631c56f1540cb810ba81cd461")
        (revision "0"))
    (package
      (name "safetensors-h")
      (version (git-version "0" revision commit))
      (source
       (origin
         (method git-fetch)
         (uri (git-reference
               (url "https://github.com/hsnyder/safetensors.h")
               (commit commit)))
         (file-name (git-file-name name version))
         (sha256
          (base32 "1ay0dvb1c7ah3b53glqvri6w06ndsr7gaxkh4dnvkg3214mf5dkc"))))
      (build-system copy-build-system)
      (arguments
       (list
        #:install-plan
        #~'(("safetensors.h" "include/")
            ("LICENSE" "share/doc/safetensors-h/"))))
      (home-page "https://github.com/hsnyder/safetensors.h")
      (synopsis "Single-header C library to read safetensors files")
      (description
       "This is a public domain single-header C library for reading
.safetensors files, which are sometimes used to store machine learning
models.")
      (license license:unlicense))))
