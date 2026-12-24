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
;;; Packages of Intel's AI stack, which Guix keeps in (gnu packages
;;; oneapi).
;;;
;;; Code:

(define-module (aiguix packages oneapi)
  #:use-module (guix build-system cmake)
  #:use-module (guix build-system copy)
  #:use-module (guix build-system meson)
  #:use-module (guix build-system pyproject)
  #:use-module (guix download)
  #:use-module (guix gexp)
  #:use-module (guix git-download)
  #:use-module ((guix licenses) #:prefix license:)
  #:use-module (guix packages)
  #:use-module (guix utils)
  #:use-module (gnu packages)
  #:use-module (gnu packages algebra)
  #:use-module (gnu packages bash)
  #:use-module (gnu packages bison)
  #:use-module (gnu packages boost)
  #:use-module (gnu packages calendar)
  #:use-module (gnu packages check)
  #:use-module (gnu packages cmake)
  #:use-module (gnu packages compiler-tools)
  #:use-module (gnu packages compression)
  #:use-module (gnu packages cpp)
  #:use-module (gnu packages curl)
  #:use-module (gnu packages dns)
  #:use-module (gnu packages graphviz)
  #:use-module (gnu packages image-processing)
  #:use-module (gnu packages libedit)
  #:use-module (gnu packages linux)
  #:use-module (gnu packages llvm)
  #:use-module (gnu packages logging)
  #:use-module ((gnu packages machine-learning)
                #:select (dlpack
                          python-scikit-learn
                          python-sentencepiece
                          sentencepiece))
  #:use-module (gnu packages mpi)
  #:use-module (gnu packages ncurses)
  #:use-module (gnu packages oneapi)
  #:use-module (gnu packages opencl)
  #:use-module (gnu packages parallel)
  #:use-module (gnu packages pciutils)
  #:use-module (gnu packages pcre)
  #:use-module (gnu packages pkg-config)
  #:use-module (gnu packages pretty-print)
  #:use-module (gnu packages profiling)
  #:use-module ((gnu packages protobuf)
                #:hide (protobuf-static-for-onnxruntime))
  #:use-module (gnu packages python)
  #:use-module (gnu packages python-build)
  #:use-module (gnu packages python-science)
  #:use-module ((gnu packages python-web) #:select (python-requests))
  #:use-module (gnu packages python-xyz)
  #:use-module (gnu packages regex)
  #:use-module (gnu packages serialization)
  #:use-module (gnu packages stb)
  #:use-module (gnu packages tls)
  #:use-module ((gnu packages version-control) #:select (git-minimal))
  #:use-module (gnu packages video)
  #:use-module (gnu packages vulkan)
  #:use-module (gnu packages web)
  #:use-module (gnu packages xml)
  #:use-module (gnu packages xorg)
  #:use-module (aiguix packages audio)
  #:use-module (aiguix packages cpp)
  #:use-module (aiguix packages flashing-tools)
  #:use-module (aiguix packages llvm)
  #:use-module (aiguix packages machine-learning)
  #:use-module (aiguix packages monitoring)
  #:use-module (aiguix packages protobuf)
  #:use-module (aiguix packages python-web)
  #:use-module (aiguix packages rpc)
  #:use-module (aiguix packages version-control)
  #:use-module (aiguix packages video)
  #:use-module (aiguix packages vulkan)
  #:use-module (aiguix packages web))

;; The loader of Guix finds drivers such as intel-compute-runtime only
;; through LD_LIBRARY_PATH.  This variant finds them in the profile.
(define-public level-zero/driver-path
  (hidden-package
   (package
     (inherit level-zero)
     (source
      (origin
        (inherit (package-source level-zero))
        (patches
         (list (local-file "patches/level-zero-guix-driver-path.patch")))))
     (native-search-paths
      (list (search-path-specification
             (variable "GUIX_LEVEL_ZERO_DRIVER_PATH")
             (files '("lib"))))))))

(define-public level-zero-npu-extensions
  ;; There are no releases; this is the commit that the NPU plugin of
  ;; OpenVINO 2026.5.1 uses.
  (let ((commit "b11dc98b48f9f0dbb8c3b44f73b42f295a32097f")
        (revision "0"))
    (package
      (name "level-zero-npu-extensions")
      (version (git-version "0.0.0" revision commit))
      (source
       (origin
         (method git-fetch)
         (uri (git-reference
               (url "https://github.com/intel/level-zero-npu-extensions")
               (commit commit)))
         (file-name (git-file-name name version))
         (sha256
          (base32 "05wj4240z0yrbsxbvsz2skbch2ajrxpgjvvqkia59iz2aqgyqn6k"))))
      (build-system copy-build-system)
      (arguments
       (list
        ;; Users include these headers by name alone, as
        ;; <ze_graph_ext.h>, and they include "ze_api.h" the same way.
        ;; level-zero installs that in include/level_zero, which its
        ;; level-zero.pc adds to the search path; install them there
        ;; too, so that in a profile one search path finds both.
        #:install-plan
        #~'(("." "include/level_zero"
             #:include-regexp ("\\.h$")))))
      (home-page "https://github.com/intel/level-zero-npu-extensions")
      (synopsis "Level Zero extension headers for Intel NPUs")
      (description
       "This package provides the headers of the Level Zero extensions for the
neural processing unit (NPU) of Intel CPUs, such as the graph extension used
to load and run compiled models.  The NPU driver, the NPU plugin of OpenVINO
and the NPU compiler are built against them.")
      (license license:expat))))

(define-public openvino
  (package
    (name "openvino")
    (version "2026.5.1")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/openvinotoolkit/openvino")
             (commit version)))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1jwv07qi79qsxzwjq68vhvay9x1ny8bpnssa1npw6hapy8mcxa8v"))
       (modules '((guix build utils)))
       (snippet
        #~(begin
            (define (add-source source directory unused)
              ;; Copy SOURCE to DIRECTORY, where upstream expects a Git
              ;; submodule, and remove its UNUSED third-party directories.
              (copy-recursively source directory)
              (for-each make-file-writable
                        (find-files directory #:directories? #t))
              (with-directory-excursion (string-append directory
                                                       "/third_party")
                (for-each delete-file-recursively unused)))

            ;; The GPU plugin reads its tuning cache, cache.json, with
            ;; RapidJSON.  It takes an installed RapidJSON if there is one,
            ;; and the bundled copy otherwise; take the one of Guix.
            (delete-file-recursively
             "src/plugins/intel_gpu/thirdparty/rapidjson")

            ;; The CPU plugin needs OpenVINO's fork of oneDNN, which carries
            ;; OpenVINO-specific patches.  It is built for x86_64 without GPU
            ;; runtime and without tests.
            (add-source
             #$(origin
                 (method git-fetch)
                 (uri (git-reference
                       (url "https://github.com/openvinotoolkit/oneDNN")
                       (commit "12bc410b707814ea1e9082094cb2e930c9e6c319")))
                 (file-name "openvino-onednn-cpu-checkout")
                 (sha256
                  (base32
                   "1ny2gr4rw5pjna5gx5s1a5ai20a63dlb1f8sknx1yzd5s3i4gzfg")))
             "src/plugins/intel_cpu/thirdparty/onednn"
             '("gtest" "level_zero" "mdapi" "ngen" "opencl"
               "xbyak_aarch64" "xbyak_riscv"))

            ;; The GPU plugin builds oneDNN as an ExternalProject, without
            ;; CPU runtime and without tests.  The source of the onednn
            ;; package cannot be used: its snippet empties generated files
            ;; that the package regenerates with castxml.
            (add-source
             #$(origin
                 (method git-fetch)
                 (uri (git-reference
                       (url "https://github.com/oneapi-src/oneDNN")
                       (commit "ea401d0eac9f4b7abb2fc52a38eb59bc17fe6067")))
                 (file-name "openvino-onednn-gpu-checkout")
                 (sha256
                  (base32
                   "0v6a6c731ams0mgdgj0c68v313ck73hzd2lx8205j9077zjs70ws")))
             "src/plugins/intel_gpu/thirdparty/onednn_gpu"
             '("gtest" "xbyak_aarch64" "xbyak_riscv"))

            ;; OpenVINO's fork of MLAS from ONNX Runtime, which has no
            ;; releases of its own.
            (copy-recursively
             #$(origin
                 (method git-fetch)
                 (uri (git-reference
                       (url "https://github.com/openvinotoolkit/mlas")
                       (commit "d1bc25ec4660cddd87804fcf03b2411b5dfb2e94")))
                 (file-name "openvino-mlas-checkout")
                 (sha256
                  (base32
                   "0579j55y31frqfmc527cbflqadpfc2jbs4hqypq4kh3p854r1i8b")))
             "src/plugins/intel_cpu/thirdparty/mlas")

            ;; TernOCL, OpenCL kernels for weights of two bits, which has no
            ;; releases.  The GPU plugin embeds four of its files as strings.
            (copy-recursively
             #$(origin
                 (method git-fetch)
                 (uri (git-reference
                       (url "https://github.com/libxsmm/TernOCL")
                       (commit "43ce83e1cdec77ecf83bf5680b1d4393d1b1e7e6")))
                 (file-name "openvino-ternocl-checkout")
                 (sha256
                  (base32
                   "1klzn4cpiasj2nc6jy3jhaw14fsyq5k4rilwz0l2vdv5bf58gwli")))
             "src/plugins/intel_gpu/thirdparty/TernOCL")))))
    (build-system cmake-build-system)
    (outputs '("out" "developer"))
    (arguments
     (list
      ;; As recommended by upstream; debugging information would be huge.
      #:build-type "Release"
      ;; The unit tests need OpenVINO's fork of googletest, and the frontend
      ;; tests need models generated with TensorFlow and PaddlePaddle at
      ;; build time.  python-openvino checks that the libraries load.
      #:tests? #f
      #:configure-flags
      #~(list
         ;; The package format decides the installation layout.  The
         ;; default, an archive, puts the libraries in
         ;; runtime/lib/intel64 and the headers in runtime/include;
         ;; the formats for distributions, such as conda-forge, use
         ;; the GNU layout of lib, include and share, with the
         ;; plugins in lib/openvino-<version>.
         "-DCPACK_GENERATOR=CONDA-FORGE"
         ;; Setting CI_BUILD_NUMBER (see 'set-version') would otherwise
         ;; turn warnings into errors, as in upstream's CI.
         "-DCMAKE_COMPILE_WARNING_AS_ERROR=OFF"
         "-DENABLE_SYSTEM_TBB=ON"
         "-DENABLE_SYSTEM_PUGIXML=ON"
         "-DENABLE_SYSTEM_PROTOBUF=ON"
         "-DENABLE_SYSTEM_FLATBUFFERS=ON"
         "-DENABLE_SYSTEM_SNAPPY=ON"
         "-DENABLE_SYSTEM_OPENCL=ON"
         "-DENABLE_SYSTEM_LEVEL_ZERO=ON"
         ;; The oneDNN fork of the CPU plugin needs OpenCL headers even
         ;; without GPU runtime; use those from Guix.
         (string-append "-DDNNL_OCL_INCLUDE_DIR="
                        #$(this-package-input "opencl-headers")
                        "/include")
         "-DTHREADING=TBB"
         ;; onetbb is built without hwloc, so there is no TBBBind
         ;; library; do not download a prebuilt static one.
         "-DENABLE_TBBBIND_2_5=OFF"
         ;; The JAX frontend is only installed with the Python
         ;; bindings, but openvino.pc would list it anyway.
         "-DENABLE_OV_JAX_FRONTEND=OFF"
         ;; This would download a prebuilt NPU compiler; the NPU driver
         ;; and plugin load the one of npu-compiler instead.
         "-DENABLE_INTEL_NPU_COMPILER=OFF"
         ;; The internal NPU tools, such as compile_tool, need the
         ;; bundled gflags.
         "-DENABLE_INTEL_NPU_INTERNAL=OFF"
         ;; Windows-only telemetry client of the AUTO plugin.
         "-DENABLE_IPF_CLIENT_API=OFF"
         ;; Example plugin for plugin developers.
         "-DENABLE_TEMPLATE=OFF"
         "-DENABLE_NCC_STYLE=OFF"
         "-DENABLE_CLANG_FORMAT=OFF"
         "-DENABLE_SAMPLES=OFF"
         "-DENABLE_TESTS=OFF"
         ;; The Python bindings are built by python-openvino.
         "-DENABLE_PYTHON=OFF"
         "-DENABLE_WHEEL=OFF"
         ;; The Node.js bindings download their headers at build time.
         "-DENABLE_JS=OFF")
      #:phases
      #~(modify-phases %standard-phases
          (add-after 'unpack 'use-system-liburing
            (lambda _
              ;; Link against liburing from Guix instead of building the
              ;; bundled copy, and do not export or install it.
              (substitute* "thirdparty/dependencies.cmake"
                (("add_subdirectory\\(thirdparty/liburing [A-Z_]+\\)")
                 (string-append
                  "pkg_search_module(liburing REQUIRED IMPORTED_TARGET"
                  " GLOBAL liburing)\n"
                  "    add_library(openvino::liburing ALIAS"
                  " PkgConfig::liburing)"))
                ((".*TARGET openvino_liburing PROPERTY EXPORT_NAME.*") "")
                ((".*export_targets\\(TARGET openvino::liburing.*") "")
                ((".*INSTALL_INCLUDE_DIRECTORIES .*openvino::liburing.*") "")
                ((".*ov_install_static_lib\\(openvino_liburing.*") ""))))
          (add-after 'unpack 'use-system-npu-extensions
            (lambda* (#:key inputs #:allow-other-keys)
              ;; The headers of the NPU extensions of Level Zero, a Git
              ;; submodule of OpenVINO, come from the package
              ;; level-zero-npu-extensions: point the target
              ;; LevelZero::NPUExt of the NPU plugin to its
              ;; include/level_zero instead of the empty submodule.
              (substitute* "src/plugins/intel_npu/thirdparty/CMakeLists.txt"
                (("\\$\\{CMAKE_CURRENT_SOURCE_DIR\\}/level-zero-ext/")
                 (dirname
                  (search-input-file inputs
                                     "include/level_zero/ze_graph_ext.h"))))))
          (add-after 'unpack 'find-level-zero
            (lambda* (#:key inputs #:allow-other-keys)
              ;; The VM utilities of the NPU plugin wait for the target
              ;; prepare_ze_headers, which copies the headers of the
              ;; bundled Level Zero into the build directory.  With the
              ;; Level Zero of Guix, the target does not exist and CMake
              ;; stops; the headers are in the store from the start, so
              ;; there is nothing to wait for.
              (substitute*
                  "src/plugins/intel_npu/src/utils/src/vm/CMakeLists.txt"
                (("^add_dependencies\\(.* prepare_ze_headers\\)") ""))
              ;; The NPU plugin opens the Level Zero loader with dlopen by
              ;; its name alone, libze_loader.so.1, which nothing on Guix
              ;; resolves: the plugin does not link to the loader, so no
              ;; RUNPATH names it.  Give its full file name in the store
              ;; instead.  That name ends in ".1", the suffix that the code
              ;; appends to the bare name; remove that step.
              (substitute* "src/common/zero_loader/src/zero.api.cpp"
                (("ov::util::make_plugin_library_name\\(\\{\\}, baseName\\);")
                 (string-append
                  "std::filesystem::path(\""
                  (search-input-file inputs "lib/libze_loader.so.1")
                  "\");"))
                (("libpath \\+= LIB_ZE_LOADER_SUFFIX;") ""))))
          (add-after 'unpack 'accept-protobuf-6
            (lambda _
              ;; OpenVINO requires protobuf release 26 or newer and checks
              ;; the minor component of the version, as in 6.31.1.  The
              ;; CMake package of protobuf 6 gives the release number as
              ;; the major component instead, 31.1.0; check that.
              (substitute* "thirdparty/dependencies.cmake"
                (("if\\(Protobuf_VERSION_MINOR VERSION_LESS 26\\)")
                 "if(Protobuf_VERSION_MAJOR VERSION_LESS 26)"))))
          (add-after 'unpack 'keep-install-rpath
            (lambda _
              ;; The layout chosen with CPACK_GENERATOR removes the
              ;; RUNPATHs when installing, as libraries in distributions
              ;; lie in standard directories.  Guix has none: the plugins
              ;; and frontends find libopenvino.so and the other libraries
              ;; through their RUNPATHs.  Keep them, as upstream does for
              ;; Homebrew, which relies on RUNPATHs too.
              (with-directory-excursion "cmake/developer_package/packaging"
                (substitute* "common-libraries.cmake"
                  (("if\\(CPACK_GENERATOR STREQUAL \"BREW\"\\)")
                   "if(TRUE)")))))
          (add-before 'configure 'set-version
            (lambda _
              ;; Without Git, the build number would be guessed.
              (setenv "CI_BUILD_NUMBER"
                      (string-append #$version "-000-guix"))))
          (add-after 'install 'fix-pkg-config-file
            (lambda _
              ;; openvino.pc lists pugixml for every program that links to
              ;; openvino, although only libopenvino.so uses it and finds it
              ;; through its RUNPATH.  pugixml is not propagated, so
              ;; linking such programs would fail; list it for static
              ;; linking only.
              (substitute* (string-append #$output
                                          "/lib/pkgconfig/openvino.pc")
                ((" -lpugixml") "")
                (("^Libs\\.private: ") "Libs.private: -lpugixml "))))
          (add-after 'install 'install-developer-package
            (lambda _
              ;; Internal headers, static helper libraries and CMake scripts
              ;; needed to build extensions such as the Python bindings.
              (invoke "cmake" "--install" "."
                      "--component" "developer_package"
                      "--prefix" #$output:developer))))))
    (native-inputs (list pkg-config python-minimal))
    ;; The public header openvino/core/parallel.hpp includes TBB headers, and
    ;; OpenVINOConfig.cmake and openvino.pc require TBB.
    (propagated-inputs (list onetbb))
    (inputs (list abseil-cpp
                  flatbuffers
                  ittapi
                  level-zero/driver-path
                  level-zero-npu-extensions
                  libva
                  liburing
                  nlohmann-json
                  onnx
                  opencl-clhpp
                  opencl-headers
                  opencl-icd-loader
                  protobuf-6
                  pugixml
                  rapidjson
                  snappy
                  xbyak))
    ;; Let the Level Zero and OpenCL loaders find the drivers, such as
    ;; intel-compute-runtime, when both are in the same profile.
    (native-search-paths
     (append (package-native-search-paths level-zero/driver-path)
             (package-native-search-paths opencl-icd-loader)))
    (supported-systems '("x86_64-linux"))
    (home-page "https://docs.openvino.ai/")
    (synopsis "Toolkit for optimizing and deploying AI inference")
    (description
     "OpenVINO is a toolkit for optimizing and deploying deep learning models.
It converts models from frameworks such as TensorFlow, TensorFlow Lite and
PyTorch into its own intermediate representation and runs them on CPUs,
Intel GPUs and the NPU of Intel CPUs.  On the NPU, it needs
@code{linux-npu-driver} and @code{npu-compiler} in the same profile.")
    ;; OpenVINO and oneDNN are under the Apache 2.0 license, MLAS under Expat,
    ;; the kernels of TernOCL under the 3-clause BSD license.
    (license (list license:asl2.0 license:expat license:bsd-3))))

(define-public intel-compute-runtime
  (package
    (name "intel-compute-runtime")
    (version "26.40.40196.8")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/intel/compute-runtime")
             (commit version)))
       (file-name (git-file-name name version))
       (sha256
        (base32 "00255v5gnsm4jxncxxzh94iwb93jkljly9l9f94qw7h74imp8g2z"))))
    (build-system cmake-build-system)
    (arguments
     (list
      #:tests? #f
      #:configure-flags
      #~(let ((igc #$(this-package-input "intel-graphics-compiler")))
          (list
           ;; #:tests? #f does not keep the build from compiling the unit
           ;; tests, which takes long and much disk space.
           "-DNEO_SKIP_UNIT_TESTS=1"
           ;; The NEO_* environment variables, such as
           ;; NEO_OverridePreemptionSurfaceSizeInMb, work in the release
           ;; build.
           "-DRELEASE_WITH_REGKEYS=TRUE"
           ;; Only the DRM driver model of Linux, not the one of WSL.
           "-DDISABLE_WDDM_LINUX=TRUE"
           ;; ocloc loads libigdfcl.so.2 from there while it compiles the
           ;; built-in kernels during the build.
           (string-append "-DIGC_DIR=" igc)
           ;; The default is /etc/OpenCL/vendors; opencl-icd-loader finds
           ;; the file in the profile through OCL_ICD_VENDORS.
           (string-append "-DOCL_ICD_VENDORDIR="
                          #$output "/etc/OpenCL/vendors")
           "-DCMAKE_BUILD_WITH_INSTALL_RPATH=ON"
           ;; ocloc needs libocloc.so, which CMake installs without
           ;; setting its RPATH, and the drivers load libigdfcl.so.2 and
           ;; libigc.so with dlopen by their bare names.
           (string-append "-DCMAKE_INSTALL_RPATH="
                          #$output "/lib;"
                          igc "/lib")))
      #:phases
      #~(modify-phases %standard-phases
          (add-after 'unpack 'allow-rpath
            (lambda _
              ;; CMakeLists.txt force-sets CMAKE_SKIP_RPATH to YES,
              ;; overriding every RPATH flag above -- confirmed by
              ;; rebuilds showing only glibc/gcc's implicit defaults
              ;; in RUNPATH. Upstream relies on system ldconfig
              ;; instead, which doesn't apply to Guix's store layout.
              (substitute* "CMakeLists.txt"
                (("set\\(CMAKE_SKIP_RPATH YES CACHE BOOL \"\" FORCE\\)")
                 "set(CMAKE_SKIP_RPATH NO CACHE BOOL \"\" FORCE)")))))))
    (inputs (list gmmlib intel-graphics-compiler libva zlib))
    (native-inputs (list level-zero pkg-config))
    (home-page "https://github.com/intel/compute-runtime")
    (synopsis
     "Intel Graphics Compute Runtime for oneAPI Level Zero and OpenCL")
    (description
     "NEO (intel-compute-runtime) implements the OpenCL 3.0
and oneAPI Level Zero APIs for Intel GPUs, from integrated graphics
(Tiger Lake through Panther Lake) through discrete cards (DG1, Arc
Alchemist, Arc Battlemage).  It loads the Intel Graphics Compiler at
runtime to JIT-compile OpenCL C/SPIR-V kernels submitted by
applications into Intel GPU machine code.")
    (license license:expat)))

(define-public intel-graphics-compiler
  (package
    (name "intel-graphics-compiler")
    (version "2.42.6")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/intel/intel-graphics-compiler")
             (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "08j9nqh1v30x8iy69rk0limpj1xjl4h32p8fs8fix0cqazgrn7s0"))
       (modules '((guix build utils)))
       (snippet
        #~(begin
            ;; IRBuilderGeneratorCodeGen.cmake compiles some sources with
            ;; clang for x86_64-pc-windows, with -nostdinc and the copy of
            ;; the clang headers that IGC ships.  CPLUS_INCLUDE_PATH still
            ;; reaches clang, so their stdint.h would include the one of
            ;; glibc, where int64_t is long, which has 32 bits on Windows.
            ;; Without a hosted C library it does not.
            (substitute* "IGC/cmake/IRBuilderGeneratorCodeGen.cmake"
              (("-target x86_64-pc-windows" all)
               (string-append all " -ffreestanding")))
            ;; LLVMModule->dump() only exists when LLVM is built with
            ;; assertions, which the LLVM of Guix is not.
            (substitute* "IGC/AdaptorOCL/dllInterfaceCompute.cpp"
              (("LLVMModule->dump\\(\\);") ";"))))))
    (build-system cmake-build-system)
    (arguments
     (list
      #:tests? #f
      #:configure-flags
      #~(let ((clang #$(this-package-native-input "clang-for-igc"))
              (lld #$(this-package-native-input "lld-for-igc"))
              (llvm #$(this-package-native-input "llvm-for-igc"))
              (opencl-clang #$(this-package-native-input "opencl-clang"))
              (spirv-llvm-translator
               #$(this-package-native-input "spirv-llvm-translator"))
              (zlib #$(this-package-input "zlib")))
          (list "-DIGC_OPTION__LLVM_MODE=Prebuilds"
                (string-append "-DIGC_OPTION__LLVM_PREFERRED_VERSION="
                               #$(package-version llvm-for-igc))
                (string-append "-DCMAKE_INSTALL_PREFIX=" #$output)
                ;; libigc and libigdfcl link against LLVM, zlib, opencl-clang
                ;; and the translator; CMake does not add them to the RPATH
                ;; by itself.
                "-DCMAKE_INSTALL_RPATH_USE_LINK_PATH=ON"
                (string-append "-DCMAKE_INSTALL_RPATH="
                               llvm "/lib;"
                               zlib "/lib;"
                               opencl-clang "/lib;"
                               spirv-llvm-translator "/lib")
                (string-append "-DCMAKE_PREFIX_PATH="
                               llvm ";"
                               spirv-llvm-translator ";" opencl-clang)
                ;; The defaults point to prebuilt LLD for Windows.
                (string-append "-DIGC_OPTION__LLDELF_LIB_DIR=" lld)
                (string-append "-DIGC_OPTION__LLD_BIN_DIR=" lld)
                (string-append "-DIGC_OPTION__LLDELF_H_DIR=" lld)
                ;; The opencl-c.h of clang; without it, the build searches
                ;; the directory of the clang binary for the file.
                (string-append "-DIGC_OPTION__OPENCL_HEADER_PATH="
                               clang "/lib/clang/"
                               #$(version-major
                                  (package-version llvm-for-igc))
                               "/include/opencl-c.h")
                "-DCMAKE_INSTALL_LIBDIR=lib"))
      #:phases
      #~(modify-phases %standard-phases
          ;; IGC builds vc-intrinsics, SPIRV-Tools and SPIRV-Headers with
          ;; itself and looks for them next to its source directory.
          (add-after 'unpack 'add-vc-intrinsics
            (lambda _
              (copy-recursively #$(package-source vc-intrinsics)
                                "../vc-intrinsics")))
          (add-after 'unpack 'add-spirv-tools
            (lambda _
              (copy-recursively #$(package-source spirv-tools-for-igc)
                                "../SPIRV-Tools")))
          ;; IGC uses capabilities, such as PredicatedIOINTEL, that are
          ;; newer than spirv-headers; take the SPIR-V headers and tools that
          ;; Guix provides for IGC.
          (add-after 'unpack 'add-spirv-headers
            (lambda _
              (copy-recursively #$(package-source spirv-headers-1.4.357.0)
                                "../SPIRV-Headers")))
          ;; As in Guix, build in a subdirectory of the source.
          (replace 'configure
            (lambda* (#:key configure-flags #:allow-other-keys)
              (mkdir-p "build")
              (chdir "build")
              (apply invoke "cmake" ".." configure-flags))))))
    (inputs (list libedit ncurses zlib zstd))
    (native-inputs
     (list bison
           clang-for-igc
           flex
           git-minimal
           lld-for-igc
           llvm-for-igc
           opencl-clang-22
           pkg-config
           python
           python-mako
           python-pyyaml
           spirv-headers-1.4.357.0
           spirv-llvm-translator-22
           spirv-tools-for-igc))
    (home-page "https://github.com/intel/intel-graphics-compiler")
    (synopsis "Intel Graphics Compiler for OpenCL")
    (description
     "The Intel Graphics Compiler (IGC) is an LLVM-based compiler for OpenCL
targeting Intel graphics hardware.")
    (license license:expat)))

(define-public linux-npu-driver
  (package
    (name "linux-npu-driver")
    (version "1.38.0")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/intel/linux-npu-driver")
             (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0qf1jh1p2xvxm1zsr0ww8m3svdhg7amdfvh2j3idrh7n6bknnl23"))
       (modules '((guix build utils)))
       (snippet
        ;; Remove the nonfree NPU firmware and the bundled Perfetto SDK;
        ;; the SDK comes from the source of perfetto.
        #~(for-each delete-file-recursively
                    '("firmware/bin" "third_party/perfetto")))))
    (build-system cmake-build-system)
    (arguments
     (list
      #:configure-flags
      #~(list
         ;; intel-npu-smi, which shows the use of the NPU, as xpu-smi
         ;; does for GPUs; upstream does not build it by default.
         "-DENABLE_TOOLS_BUILD=ON"
         ;; Tracing with Perfetto, turned on at run time with
         ;; ZE_INTEL_NPU_LOGPERFETTO.
         "-DENABLE_NPU_PERFETTO_BUILD=ON"
         ;; The validation tests need a real NPU.
         "-DENABLE_VALIDATION_BUILD=OFF")
      #:phases
      #~(modify-phases %standard-phases
          (add-after 'unpack 'unpack-npu-compiler-elf
            (lambda _
              ;; The ELF library, a Git submodule of the driver, fetched as
              ;; an origin in the native inputs instead.  It has no install
              ;; rules and is built as part of the driver, which also
              ;; provides the firmware API headers it needs.
              (copy-recursively
               #$(this-package-native-input "npu-compiler-elf-checkout")
               "third_party/npu_compiler_elf")))
          (add-after 'unpack 'use-system-npu-extensions
            (lambda* (#:key inputs #:allow-other-keys)
              ;; The headers of the NPU extensions of Level Zero, a Git
              ;; submodule of the driver, come from the package
              ;; level-zero-npu-extensions: use its include/level_zero.
              (substitute*
                  "third_party/cmake/level-zero-npu-extensions.cmake"
                (("\\$\\{CMAKE_CURRENT_SOURCE_DIR\\}/[a-z-]+")
                 (dirname
                  (search-input-file inputs
                                     "include/level_zero/ze_graph_ext.h"))))))
          (add-after 'unpack 'use-perfetto-sdk
            (lambda _
              ;; The driver builds the Perfetto SDK, two source files,
              ;; into itself; take them from the source of perfetto
              ;; instead of the bundled copy, which the snippet removed.
              (substitute* "third_party/cmake/perfetto.cmake"
                (("\\$\\{CMAKE_CURRENT_SOURCE_DIR\\}/perfetto")
                 #$(package-source perfetto)))))
          (replace 'check
            (lambda* (#:key tests? #:allow-other-keys)
              ;; The unit tests use mocks instead of a real NPU.  Skip the
              ;; suites that need a model or a compiled blob, which the
              ;; validation tests would download.
              (when tests?
                (invoke "bin/npu_shared_tests")
                (invoke "bin/ze_intel_npu_tests"
                        (string-append "--gtest_filter=-"
                                       "CommandListGraphApiTest.*:"
                                       "CompilerInDriver.*:"
                                       "GraphExecution.*:"
                                       "GraphNativeTest.*"))))))))
    (native-inputs
     (list googletest
           (origin
             (method git-fetch)
             (uri (git-reference
                   (url "https://github.com/openvinotoolkit/npu_compiler_elf")
                   (commit "d325f45f2cb405b5fa2ff17a30de9469f1641b73")))
             (file-name "npu-compiler-elf-checkout")
             (sha256
              (base32
               "0xbaxxn45q662khma8kcs1s0hnl9l58ylcav30a16mvjjjkyx4cf")))
           pkg-config))
    ;; Upstream builds against Level Zero 1.32.0.  The driver reports the
    ;; API version of the headers it is built with, 1.17 here;
    ;; newer headers would claim functions that it does not implement.
    (inputs (list level-zero-1.32.0 level-zero-npu-extensions yaml-cpp))
    (supported-systems '("x86_64-linux"))
    (home-page "https://github.com/intel/linux-npu-driver")
    (synopsis "User-space driver for the NPU of Intel CPUs")
    (description
     "This package provides the Level Zero driver for the neural processing
unit (NPU) of Intel Core Ultra CPUs, which lets programs such as OpenVINO run
inference on it through the @code{intel_vpu} kernel driver.  It also provides
@command{intel-npu-smi}, which shows the use and frequency of the NPU.  The
NPU firmware is not part of this package.  To compile models, the driver
needs the NPU compiler, a separate package, installed in the same profile;
without it, the driver can only run models compiled beforehand.  For users
to access the NPU, add @code{npu-service-type} from @code{(aiguix services
npu)} to the @code{operating-system} configuration.")
    (license license:expat)))

(define-public npu-compiler
  ;; Upstream tags only releases of the NPU driver.  This commit on the
  ;; branch develop, titled "2026.5.1 Update Content", is the source
  ;; for OpenVINO 2026.5.1, the version of openvino.
  (let ((commit "2504676f126743605ce9551f23d108775e32e262")
        (revision "0"))
    (package
      (name "npu-compiler")
      (version (git-version "2026.5.1" revision commit))
      (source
       (origin
         (method git-fetch)
         (uri (git-reference
               (url "https://github.com/openvinotoolkit/npu_compiler")
               (commit commit)))
         (file-name (git-file-name name version))
         (sha256
          (base32 "0js64mqz9r7x6x9p2gab2g29r9k94kj8g3caqi52vh76rbyhy4di"))
         (modules '((guix build utils)))
         (snippet
          ;; git-fetch gets only the Git LFS pointers of the prebuilt SHAVE
          ;; kernels, not the kernels.  Remove them, but keep the linker
          ;; scripts.  The kernels run on the vector cores of the NPU, and
          ;; neither their source code nor the toolchain that builds them
          ;; is public.  npu-compiler-nonfree in the channel aiguix-nonfree
          ;; includes them.
          #~(for-each delete-file
                      (find-files "sw_runtime_kernels"
                                  (lambda (file stat)
                                    (and (string-contains file "/prebuild/")
                                         (not (string-suffix? ".ld"
                                                              file)))))))))
      (build-system cmake-build-system)
      (arguments
       (list
        #:build-type "Release"
        #:tests? #f
        #:configure-flags
        #~(let ((developer (search-input-directory %build-inputs
                                                   "developer_package")))
            (list
             ;; Build against the developer package of openvino.  The CI of
             ;; upstream builds inside the OpenVINO source tree instead,
             ;; which would build OpenVINO a second time.
             (string-append "-DOpenVINODeveloperPackage_DIR="
                            developer "/cmake")
             ;; The headers of the developer package put their file names
             ;; into the libraries, for example for error messages.
             ;; Shorten them, so that the libraries do not keep a
             ;; reference to the large "developer" output.
             (string-append "-DCMAKE_CXX_FLAGS=-ffile-prefix-map="
                            developer "=developer_package")
             ;; Build the compiler as the separate libraries that the NPU
             ;; driver loads ("compiler in driver"); off by default.  The
             ;; NPU plugin of OpenVINO loads them too.
             "-DBUILD_COMPILER_FOR_DRIVER=ON"
             ;; On by default, stated to say what it gives: the VM runtime,
             ;; which the NPU plugin of OpenVINO loads to run models whose
             ;; inputs and outputs have dynamic shapes.  Without the SHAVE
             ;; kernels, such models run if they consist of operations
             ;; such as convolutions and additions; activations such as
             ;; Softmax need the kernels of npu-compiler-nonfree, which
             ;; inherits this.
             "-DENABLE_NPU_EXECUTION_ENGINE=ON"))
        #:phases
        #~(modify-phases %standard-phases
            (add-after 'unpack 'unpack-submodules
              (lambda _
                ;; Three Git submodules of the compiler, fetched as origins
                ;; at the commits that it pins: npu-compiler-llvm, a fork of
                ;; LLVM with patches for the compiler; npu_compiler_elf,
                ;; which has no install rules; and the VPUNN cost model.
                ;; The fourth, gtest-parallel, is only for the tests.  The
                ;; copies keep the read-only permissions of the store; make
                ;; them writable, so that later phases such as
                ;; patch-source-shebangs can change them.
                (for-each
                 (lambda (source directory)
                   (copy-recursively source directory)
                   (for-each make-file-writable
                             (find-files directory #:directories? #t)))
                 (list #$(this-package-native-input "npu-compiler-llvm")
                       #$(this-package-native-input "npu-compiler-elf")
                       #$(this-package-native-input "npu-nn-cost-model"))
                 '("thirdparty/llvm-project"
                   "thirdparty/elf"
                   "thirdparty/vpucostmodel"))))
            (add-after 'unpack 'use-system-flatbuffers
              (lambda* (#:key inputs #:allow-other-keys)
                ;; The VPUNN cost model, a neural network that estimates how
                ;; long an operation takes on the NPU, needs FlatBuffers and
                ;; nlohmann-json as targets of the surrounding project, here
                ;; npu_compiler itself; missing ones it downloads.  Define
                ;; them all from the inputs before the cost model is added.
                (let ((flatc (search-input-file inputs "bin/flatc")))
                  (substitute* "thirdparty/CMakeLists.txt"
                    ;; Recreate what the OpenVINO source tree provides,
                    ;; with FlatBuffers and nlohmann-json from Guix.
                    (("^set\\(VPUNN_BUILD_SHARED_LIB " all)
                     (string-append
                      "find_package(nlohmann_json CONFIG REQUIRED)\n"
                      "find_package(flatbuffers CONFIG REQUIRED)\n"
                      "add_executable(flatc IMPORTED GLOBAL)\n"
                      "set_target_properties(flatc PROPERTIES"
                      " IMPORTED_LOCATION \"" flatc "\")\n"
                      "add_library(flatbuffers INTERFACE)\n"
                      "target_link_libraries(flatbuffers INTERFACE"
                      " flatbuffers::flatbuffers)\n"
                      "set(flatbuffers_TARGET flatbuffers PARENT_SCOPE)\n"
                      "set(flatc_TARGET flatc PARENT_SCOPE)\n"
                      "set(flatc_COMMAND \"" flatc "\" PARENT_SCOPE)\n"
                      all))))))
            (add-after 'unpack 'find-openvino-dependencies
              (lambda _
                ;; The developer package of openvino links to ittapi, but
                ;; does not call find_dependency for it; find it first.
                (substitute* "CMakeLists.txt"
                  (("^find_package\\(OpenVINODeveloperPackage" all)
                   (string-append "find_package(ittapi CONFIG REQUIRED)\n"
                                  all)))))
            (add-after 'unpack 'define-ze-loader-target
              (lambda* (#:key inputs #:allow-other-keys)
                ;; The VM runtime calls the Level Zero loader and links to
                ;; it as openvino::ze_loader, which the developer package
                ;; of OpenVINO 2026.5.1 does not have.  Define it with the
                ;; loader that openvino uses.
                (let ((ze-loader (search-input-file inputs
                                                    "lib/libze_loader.so")))
                  (substitute* "CMakeLists.txt"
                    (("^# Ensure output directory is available" all)
                     (string-append
                      "add_library(openvino::ze_loader SHARED IMPORTED"
                      " GLOBAL)\n"
                      "get_target_property(ze_includes"
                      " openvino::level_zero_headers"
                      " INTERFACE_INCLUDE_DIRECTORIES)\n"
                      "set_target_properties(openvino::ze_loader PROPERTIES"
                      " IMPORTED_LOCATION \"" ze-loader "\""
                      " INTERFACE_INCLUDE_DIRECTORIES \"${ze_includes}\")\n"
                      all))))))
            (add-after 'unpack 'set-commit
              (lambda _
                ;; The compiler records its commit, which the build asks
                ;; Git for; git-fetch removes the Git repository from the
                ;; source.  git-minimal stays a native input:
                ;; vpux_compiler_l0 requires Git with find_package; its
                ;; query fails quietly and leaves the commit out of the
                ;; compiler ID.
                (substitute* "cmake/compiler_commit_hash.cmake"
                  (("git rev-parse HEAD")
                   (string-append "echo " #$commit)))))
            (add-after 'unpack 'skip-driver-compiler-tests
              (lambda _
                ;; These tests need the googletest fork of OpenVINO, which
                ;; its developer package does not provide.
                (substitute* "src/vpux_driver_compiler/CMakeLists.txt"
                  (("^add_subdirectory\\(test\\)") ""))))
            (add-after 'unpack 'install-to-prefix
              (lambda _
                ;; Upstream installs everything below cid/, as a folder of
                ;; the archive that it ships with the driver.  Install to
                ;; lib/ and include/ instead, where profiles and search
                ;; paths look for them.
                (substitute* "src/CMakeLists.txt"
                  (("set\\(INSTALL_DESTINATION cid\\)")
                   "set(INSTALL_DESTINATION .)"))))
            (add-after 'unpack 'find-compiler-library
              (lambda _
                ;; The loader opens the compiler library from the directory
                ;; of the OpenVINO library that it links to, as upstream
                ;; ships both together.  That directory lies in openvino,
                ;; not in this package; give the loader the file name of
                ;; the compiler library in this package.
                (substitute* (string-append "src/vpux_driver_compiler/src/"
                                            "vpux_compiler_l0/"
                                            "vcl_compiler_loader.cpp")
                  (("ov::util::make_plugin_library_name\\([^;]*\\)\\)")
                   (string-append "std::string(\"" #$output "/lib/"
                                  "libopenvino_intel_npu_compiler.so\"))")))))
            (replace 'build
              (lambda* (#:key parallel-build? #:allow-other-keys)
                ;; Build only the libraries that are installed: the
                ;; compiler library, its loader and the VM runtime.
                (invoke "cmake" "--build" "."
                        "--parallel" (if parallel-build?
                                         (number->string
                                          (parallel-job-count))
                                         "1")
                        "--target" "openvino_intel_npu_compiler"
                        "openvino_intel_npu_compiler_loader"
                        "openvino_intel_npu_vm_runtime")))
            (replace 'install
              (lambda _
                ;; Install only the component CiD: the compiler library,
                ;; its loader and the VM runtime, with their headers.
                (invoke "cmake" "--install" "." "--component" "CiD"
                        "--prefix" #$output)
                (with-directory-excursion #$output
                  ;; cid/ holds the headers, sources and static library of
                  ;; npu_compiler_elf, for drivers that build it in;
                  ;; linux-npu-driver builds it from its own source.
                  ;; Upstream also installs npu_driver_compiler.h at the
                  ;; top, for older users; keep the one in include/.
                  (delete-file-recursively "cid")
                  (delete-file "npu_driver_compiler.h")
                  ;; Move the documentation from the top of the output to
                  ;; share/doc.
                  (let ((doc (string-append "share/doc/" #$name "-"
                                            #$version)))
                    (mkdir-p doc)
                    (for-each (lambda (file)
                                (rename-file file
                                             (string-append doc "/" file)))
                              '("CHANGES.txt" "README.md"
                                "build_manifest.json")))
                  ;; The NPU plugin of OpenVINO lies in lib/openvino-<version>
                  ;; and opens the loader and the VM runtime in that
                  ;; directory.  In a profile with openvino, these links put
                  ;; them there.  With the loader, the plugin compiles models
                  ;; without the driver, for example for an NPU that is given
                  ;; with NPU_PLATFORM but is not present.
                  (let ((plugins (string-append
                                  "lib/openvino-"
                                  #$(package-version openvino))))
                    (mkdir-p plugins)
                    (for-each
                     (lambda (library)
                       (symlink (string-append "../" library)
                                (string-append plugins "/" library)))
                     '("libopenvino_intel_npu_compiler_loader.so"
                       "libopenvino_intel_npu_vm_runtime.so")))))))))
      (native-inputs
       (list git-minimal
             (list openvino "developer")
             (origin
               (method git-fetch)
               (uri (git-reference
                     (url
                      "https://github.com/intel-staging/npu-compiler-llvm")
                     (commit "980c1ca33aad7bda278934cbb1e03268b92cf64e")))
               (file-name "npu-compiler-llvm")
               (sha256
                (base32
                 "05kkd6gpscxv1rf0fivyx0iszhcbs4b83g4xyxdr4cgknv6k5jkw")))
             (origin
               (method git-fetch)
               (uri (git-reference
                     (url
                      "https://github.com/openvinotoolkit/npu_compiler_elf")
                     (commit "5f0cf383811c2481fac8799b31bbe88d83e1562d")))
               (file-name "npu-compiler-elf")
               (sha256
                (base32
                 "02n7h73an61an7j3z7n9540d7jmzswg5adx5w5sybfplm2wibj5h")))
             (origin
               (method git-fetch)
               (uri (git-reference
                     (url "https://github.com/intel/npu-nn-cost-model")
                     (commit "13b2a659a49522738c2b5ca7ab77abe485f73b16")))
               (file-name "npu-nn-cost-model")
               (sha256
                (base32
                 "1hxcybaw5hb4gd5jlrxnf297j28rb904p5bfm7x6xf6wfbxygnlv")))
             python-minimal))
      (inputs
       (list flatbuffers
             ittapi
             level-zero/driver-path
             nlohmann-json
             openvino
             pugixml
             zlib))
      (supported-systems '("x86_64-linux"))
      (home-page "https://github.com/openvinotoolkit/npu_compiler")
      (synopsis "Model compiler for the NPU of Intel CPUs")
      (description
       "This package provides the compiler that the NPU driver
@code{linux-npu-driver} and the NPU plugin of OpenVINO use to compile
OpenVINO models for the neural processing unit (NPU) of Intel Core Ultra
CPUs.  The plugin uses it to compile models for an NPU that is not present,
given with the property @code{NPU_PLATFORM}.  It is built on MLIR and
includes the VPUNN cost model.  The prebuilt SHAVE kernels, which run
operations such as Softmax on the vector cores of the NPU, are not part of
this package: their source code is not public.  Without them, the compiler
can only compile models whose operations run on the matrix units of the NPU.
Activations such as ReLU and conversions between data types also need the
kernels, so most models fail to compile, among them every model with
@code{f32} inputs or outputs; a model of matrix multiplications in
@code{f16} compiles.")
      (license license:asl2.0))))

;; Needed by Intel Graphics Compiler, which requires this exact major version.
(define-public opencl-clang-22
  (package
    (name "opencl-clang")
    (version "22.1.4")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/intel/opencl-clang")
             (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "19416b7g4wbjfmibzgr33b1sd7yh5h1zn999064jbkfgkwp4gpd5"))
       ;; LLVM and Clang lie in separate prefixes, as in opencl-clang of
       ;; Guix.
       (patches (search-patches
                 "opencl-clang-separate-llvm-clang-prefix.patch"))))
    (build-system cmake-build-system)
    (arguments
     (list
      #:configure-flags
      #~(let ((llvm #$(this-package-input "llvm-for-igc"))
              (clang #$(this-package-input "clang-for-igc")))
          (list
           ;; The version of LLVM that the build looks for.
           (string-append "-DPREFERRED_LLVM_VERSION="
                          #$(package-version llvm-for-igc))
           ;; LLVM and Clang of Guix, instead of building them in-tree.
           (string-append "-DLLVM_DIR=" llvm "/lib/cmake/llvm")
           (string-append "-DClang_DIR=" clang "/lib/cmake/clang")
           ;; The SPIR-V translator is a package of its own.
           "-DLLVMSPIRV_INCLUDED_IN_LLVM=OFF"
           (string-append "-DSPIRV_TRANSLATOR_DIR="
                          #$(this-package-input "spirv-llvm-translator"))
           ;; Set up the tests, with lit of Guix: an in-tree build of LLVM
           ;; would provide it.
           "-DLLVM_INCLUDE_TESTS=ON"
           (string-append "-DLLVM_EXTERNAL_LIT="
                          #$(this-package-native-input "python-lit")
                          "/bin/lit")
           ;; The tests look for clang next to the tools of LLVM; here it
           ;; lies in a separate prefix.
           (string-append "-DCLANG_TOOLS_DIR=" clang "/bin")))
      #:phases
      #~(modify-phases %standard-phases
          (add-after 'unpack 'adjust-tests
            (lambda _
              ;; The tests look for occ-cli next to LLVM, as in an in-tree
              ;; build; with an external LLVM it lies in the build directory.
              (substitute* "tests/lit.site.cfg.py.in"
                (((string-append "opencl_clang_tools_dir = "
                                 "lit_config\\.substitute\\(path\\("
                                 "r\"@LLVM_TOOLS_DIR@"))
                 (string-append "opencl_clang_tools_dir = "
                                "lit_config.substitute(path("
                                "r\"@CMAKE_CURRENT_BINARY_DIR@/occ-cli")))
              ;; This test uses -cl-std=CL3.1, which Clang 22 rejects:
              ;; opencl-clang carries the patches for it in patches/clang
              ;; and applies them only when it builds Clang itself.
              (substitute* "tests/lit.cfg.py"
                (("\"Conformance\"\\]")
                 "\"Conformance\", \"cl-ext-option.cl\"]"))))
          ;; The tests are a target of the build, not registered with CTest.
          (replace 'check
            (lambda* (#:key tests? #:allow-other-keys)
              (when tests?
                (invoke "cmake" "--build" "."
                        "--target" "check-opencl-clang")))))))
    (native-inputs (list pkg-config python-lit))
    (inputs (list llvm-for-igc clang-for-igc spirv-llvm-translator-22))
    (home-page "https://github.com/intel/opencl-clang")
    (synopsis "OpenCL C compiler library for Intel GPUs, for LLVM 22")
    (description
     "opencl-clang is a library that compiles OpenCL C to LLVM IR and SPIR-V
with Clang.  Intel Graphics Compiler loads it to compile the OpenCL C
kernels of applications.  This variant is built against LLVM 22.")
    (license license:asl2.0)))   ;with LLVM exceptions

(define-public openvino-genai
  (package
    (name "openvino-genai")
    ;; Keep in sync with the version of openvino.
    (version "2026.5.1.0")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/openvinotoolkit/openvino.genai")
             (commit version)))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1mm3rgjsyiwq5ncs952xmz2lj8xg3bsq5v9fv4n5mx04r8f05c1s"))))
    (build-system cmake-build-system)
    (arguments
     (list
      #:build-type "Release"
      ;; The test suite needs models downloaded from the network; 'check'
      ;; only checks that the Python module loads.
      #:configure-flags
      ;; GGUF support cannot be disabled: some sources include the GGUF
      ;; headers even with ENABLE_GGUF=OFF.  The GGUF parser is built from
      ;; this fork of gguf-tools, which has no releases.
      (let ((gguflib
             (origin
               (method git-fetch)
               (uri (git-reference
                     (url "https://github.com/Lourdle/gguf-tools")
                     (commit "bac796ada809ac293e685db59b075971181cb008")))
               (file-name "openvino-genai-gguflib-checkout")
               (sha256
                (base32
                 "13rqvabaa8p2chk1vv3nfrap3yz8hqzhprzj9wrn5cyq0i6270na")))))
        #~(list "-DENABLE_PYTHON=ON"
                ;; openvino-tokenizers is a separate package.
                "-DBUILD_TOKENIZERS=OFF"
                ;; These would download xgrammar and the misaki
                ;; dependencies at build time.
                "-DENABLE_XGRAMMAR=OFF"
                "-DENABLE_MISAKI_CPP=OFF"
                "-DENABLE_JS=OFF"
                "-DENABLE_SAMPLES=OFF"
                "-DENABLE_TESTS=OFF"
                "-DENABLE_TOOLS=OFF"
                "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
                (string-append "-DFETCHCONTENT_SOURCE_DIR_GGUFLIB="
                               #$gguflib)
                (string-append "-DFETCHCONTENT_SOURCE_DIR_SAFETENSORS.H="
                               #$(this-package-input "safetensors-h")
                               "/include")))
      #:phases
      #~(modify-phases %standard-phases
          (add-after 'unpack 'use-guix-dependencies
            (lambda _
              ;; Use nlohmann-json, minja and pybind11 from Guix instead of
              ;; downloading them.
              (substitute* "src/cpp/CMakeLists.txt"
                (("if\\(NOT TARGET nlohmann_json\\)")
                 (string-append
                  "find_package(nlohmann_json REQUIRED)\n"
                  "if(NOT TARGET nlohmann_json::nlohmann_json)"))
                (("if\\(NOT TARGET minja\\)" all)
                 (string-append "add_library(minja INTERFACE)\n"
                                "target_link_libraries(minja INTERFACE"
                                " nlohmann_json::nlohmann_json)\n"
                                all)))
              (substitute* "src/python/CMakeLists.txt"
                (("if \\(NOT TARGET pybind11::pybind11\\)" all)
                 (string-append "set(PYBIND11_FINDPYTHON ON)\n"
                                "find_package(pybind11 REQUIRED)\n"
                                all)))))
          (add-after 'unpack 'use-gnu-layout
            (lambda _
              ;; Upstream installs into runtime/{lib,bin,include,cmake} and
              ;; the Python module into python/.
              (substitute* "src/CMakeLists.txt"
                (("runtime/lib/\\$\\{ARCH_DIR\\}") "lib")
                (("runtime/bin/\\$\\{ARCH_DIR\\}") "bin"))
              (substitute* "src/cpp/CMakeLists.txt"
                (("runtime/include") "include")
                (("runtime/cmake") "lib/cmake/OpenVINOGenAI"))
              (substitute* "src/python/CMakeLists.txt"
                (("DESTINATION python/openvino_genai")
                 (string-append
                  "DESTINATION lib/python"
                  #$(version-major+minor (package-version python))
                  "/site-packages/openvino_genai"))
                ;; libopenvino_genai.so is not next to the Python module.
                (("set\\(py_rpaths \"\\$ORIGIN\"\\)")
                 "set(py_rpaths \"${CMAKE_INSTALL_PREFIX}/lib\")"))))
          (add-after 'unpack 'locate-tokenizers
            (lambda* (#:key inputs #:allow-other-keys)
              ;; Upstream expects the tokenizers extension next to
              ;; libopenvino_genai.so.
              (substitute* "src/cpp/src/tokenizer/tokenizers_path.cpp"
                (("return with_openvino_tokenizers\\(get_ov_genai_library.*")
                 (string-append
                  "return \""
                  (search-input-file
                   inputs
                   (string-append
                    "lib/python"
                    #$(version-major+minor (package-version python))
                    "/site-packages/openvino_tokenizers/lib"
                    "/libopenvino_tokenizers.so"))
                  "\";\n")))))
          (add-after 'install 'move-documentation
            (lambda _
              ;; Upstream installs samples and licenses at the top level.
              (let ((doc (string-append #$output "/share/doc/"
                                        #$name "-" #$version)))
                (mkdir-p doc)
                (for-each (lambda (directory)
                            (rename-file
                             (string-append #$output "/" directory)
                             (string-append doc "/" directory)))
                          '("samples" "docs")))))
          (delete 'check)
          (add-after 'install 'check
            (lambda* (#:key tests? #:allow-other-keys)
              (when tests?
                (setenv "GUIX_PYTHONPATH"
                        (string-append
                         #$output "/lib/python"
                         #$(version-major+minor (package-version python))
                         "/site-packages:" (getenv "GUIX_PYTHONPATH")))
                (invoke "python3" "-c"
                        (string-append
                         "import openvino_genai;"
                         "print(openvino_genai.get_version())"))))))))
    (native-inputs (list pybind11))
    (inputs (list minja
                  nlohmann-json
                  opencl-clhpp
                  opencl-headers
                  opencl-icd-loader
                  openvino
                  python
                  safetensors-h))
    (propagated-inputs (list openvino-tokenizers python-openvino))
    (supported-systems '("x86_64-linux"))
    (home-page "https://github.com/openvinotoolkit/openvino.genai")
    (synopsis "Generative AI pipelines for OpenVINO")
    (description
     "OpenVINO GenAI provides pipelines for generative AI models on top of
OpenVINO, such as text generation with large language models, visual language
models, image generation and speech recognition.  It supports speculative
decoding, including DFlash, and comes with C++ and Python APIs.")
    (license license:asl2.0)))


(define-public openvino-tokenizers
  (package
    (name "openvino-tokenizers")
    ;; Keep in sync with the version of openvino.
    (version "2026.5.1.0")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/openvinotoolkit/openvino_tokenizers")
             (commit version)))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1d6xp16xhxv9pb2wks2l92p7vn38iv00p2krg9w2ma13bfm8gcxs"))))
    (build-system cmake-build-system)
    (arguments
     (list
      #:build-type "Release"
      #:configure-flags
      #~(list
         ;; Use the same layout as the Python wheel, where the Python module
         ;; looks for the extension.
         (string-append "-DOPENVINO_TOKENIZERS_INSTALL_LIBDIR=lib/python"
                        #$(version-major+minor (package-version python))
                        "/site-packages/openvino_tokenizers/lib")
         ;; The extension needs internal SentencePiece headers, so it is
         ;; built from the source of the sentencepiece package.
         (string-append "-DFETCHCONTENT_SOURCE_DIR_SENTENCEPIECE="
                        #$(package-source sentencepiece))
         "-DFETCHCONTENT_FULLY_DISCONNECTED=ON")
      #:phases
      #~(modify-phases %standard-phases
          (add-after 'unpack 'use-system-pcre2
            (lambda _
              ;; Link against PCRE2 from Guix instead of downloading it.
              (substitute* "src/CMakeLists.txt"
                (("FetchContent_GetProperties\\(pcre2\\)")
                 (string-append
                  "find_package(PkgConfig REQUIRED)\n"
                  "  pkg_check_modules(PCRE2 REQUIRED IMPORTED_TARGET"
                  " libpcre2-8)\n"
                  "  set(pcre2_POPULATED TRUE)"))
                (("PRIVATE pcre2-8\\)")
                 "PRIVATE PkgConfig::PCRE2)"))))
          (replace 'install
            (lambda _
              ;; Install the C++ extension with CMake and the Python
              ;; module by hand, which py-build-cmake does when upstream
              ;; builds a wheel.
              (let ((site (string-append
                           #$output "/lib/python"
                           #$(version-major+minor (package-version python))
                           "/site-packages/openvino_tokenizers")))
                (invoke "cmake" "--install" "."
                        "--component" "openvino_tokenizers")
                (copy-recursively "../source/python/openvino_tokenizers"
                                  site)
                (install-file "python/__version__.py" site))))
          (add-after 'install 'install-metadata
            (lambda _
              ;; Python packages that require openvino-tokenizers, such as
              ;; optimum-intel, look for the metadata of its wheel.
              (let ((dist-info
                     (string-append
                      #$output "/lib/python"
                      #$(version-major+minor (package-version python))
                      "/site-packages/openvino_tokenizers-" #$version
                      ".dist-info")))
                (mkdir-p dist-info)
                (call-with-output-file (string-append dist-info "/METADATA")
                  (lambda (port)
                    (format port "Metadata-Version: 2.1~%")
                    (format port "Name: openvino-tokenizers~%")
                    (format port "Version: ~a~%" #$version))))))
          ;; There are no CTest tests, and the test suite in tests/ needs
          ;; Hugging Face models from the network.  Replace the standard
          ;; 'check, which runs before 'install, with one that runs after
          ;; the Python module is installed, and check that the installed
          ;; extension loads into OpenVINO.
          (delete 'check)
          (add-after 'install 'check
            (lambda* (#:key tests? #:allow-other-keys)
              (when tests?
                ;; Put the installed module before those of the inputs.
                (setenv "GUIX_PYTHONPATH"
                        (string-append
                         #$output "/lib/python"
                         #$(version-major+minor (package-version python))
                         "/site-packages:" (getenv "GUIX_PYTHONPATH")))
                ;; Take the file name of the extension from the module, as
                ;; users do, and load the extension into a Core.
                (invoke "python3" "-c"
                        (string-append
                         "import openvino, openvino_tokenizers;"
                         "openvino.Core().add_extension("
                         "str(openvino_tokenizers._ext_path))"))))))))
    (native-inputs (list pkg-config))
    (inputs (list openvino pcre2 python))
    (propagated-inputs (list python-openvino))
    (supported-systems '("x86_64-linux"))
    (home-page "https://github.com/openvinotoolkit/openvino_tokenizers")
    (synopsis "Tokenizers for OpenVINO")
    (description
     "OpenVINO Tokenizers adds text processing operations to OpenVINO, so
that the tokenizers and detokenizers of Hugging Face models can run as
OpenVINO models.  It consists of an OpenVINO extension library and a Python
module to load it and to convert tokenizers.")
    ;; The extension bundles SentencePiece, also under the Apache 2.0 license.
    (license license:asl2.0)))

(define-public onnxruntime
  (package
    (name "onnxruntime")
    (version "1.31.1")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/microsoft/onnxruntime")
             (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0ncmqrpj1sscmwva9hpyii7p87b1q5xglxq3938lz795zgbysff1"))
       (patches
        (list
         (local-file "patches/onnxruntime-openvino-kernel-defs.patch")))))
    (build-system cmake-build-system)
    (arguments
     (list
      #:modules '((guix build cmake-build-system)
                  (guix build utils)
                  ((guix build pyproject-build-system) #:prefix py:))
      #:imported-modules (append %cmake-build-system-modules
                                 %pyproject-build-system-modules)
      #:configure-flags
      #~(list "-Donnxruntime_BUILD_UNIT_TESTS=OFF"
              "-Donnxruntime_BUILD_SHARED_LIB=ON"
              "-Donnxruntime_ENABLE_LTO=ON"
              "-Donnxruntime_ENABLE_PYTHON=ON"
              "-Donnxruntime_USE_FULL_PROTOBUF=ON"
              ;; Link the static protobuf and ONNX and hide them, as upstream
              ;; does, not the shared libraries that OpenVINO and the Python
              ;; module of ONNX use: ONNX Runtime registers its own operator
              ;; schemas in the schema registry of ONNX, which would then
              ;; also show in the Python module and break onnx.reference.
              "-DProtobuf_USE_STATIC_LIBS=ON"
              ;; The execution provider for OpenVINO, a library that ONNX
              ;; Runtime loads when a session asks for it.
              "-Donnxruntime_USE_OPENVINO=ON"
              ;; The device it uses unless the session chooses one with
              ;; the provider option device_type, as in upstream's wheel.
              "-Donnxruntime_USE_OPENVINO_CPU=ON"
              ;; XXX: Fixes build with gcc@14.
              "-DCMAKE_CXX_FLAGS=-Wl,-z,noexecstack")
      #:phases
      #~(modify-phases %standard-phases
          (add-after 'unpack 'support-onnx-1.23.2
            (lambda _
              ;; Build against ONNX 1.23.2 instead of 1.22.0: support its
              ;; new data types FLOAT6E2M3 and FLOAT6E3M2 and operator sets
              ;; up to 28.  The upstream commit is not in a release yet.
              ;; It also moves the Git submodule cmake/external/onnx, which
              ;; GNU patch refuses: apply it with Git and without that part.
              (invoke
               "git" "apply"
               #$(origin
                   (method url-fetch)
                   (uri (string-append
                         "https://github.com/microsoft/onnxruntime/commit/"
                         "988cc07aed84347a7d9b94583d15c099e6407fb7.patch"))
                   (file-name "onnxruntime-onnx-1.23.2.patch")
                   (sha256
                    (base32
                     "09dbk3fplrs3krsjcyw2kiw3r2i5xkbyg1594ng96lfq7kjq9p7j")))
               "--exclude=cmake/external/onnx")))
          (add-after 'support-onnx-1.23.2 'use-system-libraries
            (lambda _
              (with-output-to-file "cmake/external/eigen.cmake"
                (lambda _
                  (display "find_package(Eigen3 REQUIRED)\n")))
              (substitute* "cmake/external/onnxruntime_external_deps.cmake"
                ;; Take cpuinfo from Guix, as for vcpkg, instead of
                ;; downloading it.
                (("if\\(onnxruntime_USE_VCPKG AND NOT APPLE\\)")
                 "if(TRUE)")
                ;; Likewise the headers of Boost.Mp11 from Boost.
                (("FetchContent_Populate\\(mp11\\)")
                 "find_package(Boost REQUIRED)")
                (("\\$\\{mp11_SOURCE_DIR\\}/include")
                 "${Boost_INCLUDE_DIRS}"))))
          (add-after 'use-system-libraries 'chdir
            (lambda _
              (chdir "cmake")))
          (add-after 'install 'build-python
            (lambda _
              ;; setup.py packages the PEP 561 marker, but the build does
              ;; not copy it next to the other Python files.
              (install-file "../onnxruntime/py.typed" "onnxruntime")
              (invoke "python3" "../setup.py" "bdist_wheel")))
          (add-after 'build-python 'install-python
            (lambda* (#:key inputs #:allow-other-keys)
              ((assoc-ref py:%standard-phases 'install)
               #:inputs inputs
               #:outputs `(("out" . ,#$output:python)))))
          (add-after 'install-python 'add-install-to-pythonpath
            (lambda* (#:key inputs #:allow-other-keys)
              ((assoc-ref py:%standard-phases 'add-install-to-pythonpath)
               #:inputs inputs
               #:outputs `(("out" . ,#$output:python)))))
          (delete 'check)
          (add-after 'add-install-to-pythonpath 'check
            (lambda* (#:key tests? #:allow-other-keys)
              (with-directory-excursion "../onnxruntime/test/python"
                ((assoc-ref py:%standard-phases 'check)
                 #:tests? tests?
                 #:test-flags
                 `( ;XXX: NotImplementedError
                   "--ignore-glob=quantization/*"
                   ;; XXX: These tests require transformer models or have
                   ;; import issues.
                   "--ignore=transformers/test_generation.py"
                   "--ignore=transformers/test_gpt2_benchmark.py"
                   "--ignore=transformers/test_gpt2_to_onnx.py"
                   "--ignore=transformers/test_optimizer_huggingface_bert.py"
                   ,(string-append "--ignore=transformers/"
                                   "test_parity_huggingface_gpt_attention.py")
                   "--ignore=transformers/test_shape_infer_helper.py"
                   ;; XXX: onnxscript ModuleNotFound
                   "--ignore=transformers/test_gelu_fusions.py"
                   "--ignore=transformers/test_gemma3_vision.py"
                   ;; XXX: The ONNX exporter of PyTorch requires
                   ;; python-onnxscript.
                   "--ignore=test_pytorch_export_contrib_ops.py"
                   "--ignore=transformers/test_parity_gelu.py"
                   "--ignore=transformers/test_parity_layernorm.py"
                   "--ignore=transformers/test_phi_vision.py"
                   ;; XXX: Other failing tests.
                   "-k" ,(string-append
                          "not test_gelu_is_fused_by_default"
                          " and not test_inverse"))))))
          (add-after 'check 'python-sanity-check
            (lambda* (#:key tests? inputs #:allow-other-keys)
              ((assoc-ref py:%standard-phases 'sanity-check)
               #:inputs `(("sanity-check.py" . ,#$(default-sanity-check.py))
                          ,@inputs)
               #:outputs `(("out" . ,#$output:python))))))))
    (outputs (list "out" "python"))
    (inputs
     (list abseil-cpp
           boost
           cpuinfo
           dlpack
           c++-gsl
           date
           eigen-for-onnxruntime
           flatbuffers-23.5
           googletest
           nlohmann-json
           onnx-for-onnxruntime
           openvino
           protobuf-static-for-onnxruntime
           pybind11
           re2-next
           safeint
           zlib))
    (native-inputs
     (list git-minimal
           pkg-config
           python-einops
           python-wrapper
           python-numpy
           python-parameterized
           python-psutil
           python-pytest
           python-pytorch
           python-sentencepiece
           python-setuptools))
    (propagated-inputs
     (list python-coloredlogs
           python-flatbuffers
           python-numpy
           python-packaging
           python-protobuf-6
           python-sympy))
    ;; Let OpenVINO find the drivers for GPUs and NPUs, as in openvino.
    (native-search-paths (package-native-search-paths openvino))
    (supported-systems (package-supported-systems openvino))
    (home-page "https://github.com/microsoft/onnxruntime")
    (synopsis "Cross-platform, high performance scoring engine for ML models")
    (description
     "ONNX Runtime is a performance-focused complete scoring engine
for Open Neural Network Exchange (ONNX) models, with an open
extensible architecture to continually address the latest developments
in AI and Deep Learning.  ONNX Runtime stays up to date with the ONNX
standard with complete implementation of all ONNX operators, and
supports all ONNX releases (1.2+) with both future and backwards
compatibility.  This package comes with the execution provider for
OpenVINO.")
    (license license:expat)))

;; MediaPipe as OpenVINO Model Server uses it: Bazel fetches
;; this commit and applies the diffs in third_party/mediapipe of OVMS, and
;; a fix for the shared library of Protobuf.
(define (ovms-mediapipe-source ovms-version)
  (define (ovms-diff name hash)
    (origin
      (method url-fetch)
      (uri (string-append "https://raw.githubusercontent.com/openvinotoolkit/"
                          "model_server/v" ovms-version
                          "/third_party/mediapipe/" name ".diff"))
      (file-name (string-append "ovms-mediapipe-" name ".patch"))
      (sha256 (base32 hash))))

  (origin
    (method git-fetch)
    (uri (git-reference
          (url "https://github.com/google-ai-edge/mediapipe")
          (commit "2bce9dd15fa45f267c9e5f77086997c984a9f107")))
    (file-name "ovms-mediapipe-checkout")
    (sha256
     (base32 "170ynfsjsmzvl7jnci2ysl2dpz312b4l87vw72vg7zcpqr50ijag"))
    (patches
     (list (ovms-diff "ovms_strip"
                      "1zzdwv8k3h3zkwvz6vl1z6hwzbw959wfxnqm4anbzbzv3awf5rjl")
           (ovms-diff "ovms_no_litert"
                      "1miinahf0jjjhg45bwplrpgsfa9wra9src1w1shafnll6dqxjkrq")
           (ovms-diff "ovms_calculator_graph_visibility"
                      "19scf9ijhbczc00brq66v16apzj06dnf58b9y3mnjflknhmpdcva")
           (ovms-diff "ovms_constinit_definition"
                      "0q3hl4xbfi77x0fyh00kfpq3d6p08d1h25jawqnf79q3mlnzr48x")
           (ovms-diff "ovms_msvc_api3_calculator_context"
                      "01hkhcmbhpcjr3wmv60vvgd7hdhq084q15l8k261qr8jqmsxw0l9")
           (ovms-diff "ovms_plugin_type_identity"
                      "1r6icxhg3vgk7kd8qx94w12gzjgx3q13l5mwq5xfanz92gwlay14")
           (local-file "patches/ovms-mediapipe-shared-protobuf.patch")))))

(define-public ovms
  (package
    (name "ovms")
    ;; Keep in sync with the version of openvino.
    (version "2026.5.1")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/openvinotoolkit/model_server")
             (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1al4wjv45jhqziifsncr36kbbnb09l1vw87xmc3vw7gmjkahkp1f"))
       (modules '((guix build utils)))
       (snippet
        #~(begin
            ;; The CMake file builds the framework and the calculators of
            ;; MediaPipe that OVMS uses from mediapipe/.
            (copy-recursively #$(ovms-mediapipe-source version)
                              "mediapipe")
            ;; The OpenVINO inference calculators implement the interface
            ;; of the adapters of OpenVINO Model API, a header that Bazel
            ;; takes from this commit.
            (copy-recursively
             (string-append
              #$(origin
                  (method git-fetch)
                  (uri (git-reference
                        (url "https://github.com/openvinotoolkit/model_api")
                        (commit "59685a8839176109ad677320228e2ee3ff94c788")))
                  (file-name "ovms-model-api-checkout")
                  (sha256
                   (base32
                    "17ydm54zqkzyisqa08x7xzygcrw1zcj00rl3ia76dmqc00nvisxh")))
              "/src/cpp/adapters/include")
             "model_api/include")))))
    (build-system cmake-build-system)
    (arguments
     (list
      #:build-type "Release"
      #:modules '((guix build cmake-build-system)
                  (guix build utils)
                  (ice-9 textual-ports)
                  (srfi srfi-1)
                  (srfi srfi-26))
      #:phases
      #~(modify-phases %standard-phases
          (add-after 'unpack 'add-cmake-build
            ;; Upstream builds with Bazel, which Guix lacks; this CMake
            ;; file replaces it.  It builds the executable and the plugins
            ;; that upstream builds for Linux, with the targets that
            ;; bazel-targets.py reads from the BUILD files.  It builds with
            ;; Python, as upstream does, for Python nodes in MediaPipe
            ;; graphs and chat templates rendered with Jinja2, and without
            ;; cloud support (CLOUD_DISABLE=1).
            (lambda _
              (copy-file #$(local-file "aux-files/ovms/CMakeLists.txt")
                         "CMakeLists.txt")
              (copy-file #$(local-file "aux-files/ovms/bazel-targets.py")
                         "bazel-targets.py")))
          (add-after 'unpack 'adjust-mediapipe
            (lambda _
              ;; This header includes absl/status/status_macros.h, which is
              ;; newer than the Abseil of Guix.  Its macros are those that
              ;; the MediaPipe header in deps/ defines, which replaces them
              ;; anyway (see ovms_strip.diff); include that one instead.
              (substitute* "mediapipe/mediapipe/framework/port/status_macros.h"
                (("\"absl/status/status_macros\\.h\"")
                 "\"mediapipe/framework/deps/status_macros.h\""))))
          (add-after 'unpack 'adjust-sources
            (lambda _
              (with-directory-excursion "src"
                ;; Upstream's Dockerfile fills these in with sed.
                (substitute* "version.cpp"
                  (("REPLACE_PROJECT_VERSION") #$version)
                  (("REPLACE_BAZEL_BUILD_FLAGS") "none (CMake build)"))
                ;; It uses stat, whose header Bazel provided indirectly.
                (substitute* "schema.cpp"
                  (("^#include <utility>" all)
                   (string-append all "\n#include <sys/stat.h>"))))))
          (add-after 'adjust-sources 'locate-tokenizers
            (lambda _
              ;; OVMS loads the extension of openvino-tokenizers, which
              ;; LLMs need, by its file name alone, and only warns if that
              ;; fails.  Give its full file name in the store; it lies in
              ;; the layout of the Python wheel, below site-packages.
              (let ((tokenizers #$(this-package-input "openvino-tokenizers")))
                (substitute* "src/servable_management/modelmanager.cpp"
                  (("\"libopenvino_tokenizers\\.so\"")
                   (string-append
                    "\""
                    (car (find-files tokenizers
                                     "^libopenvino_tokenizers\\.so$"))
                    "\""))))))
          (replace 'check
            ;; The test suite needs Bazel, test models and network access.
            (lambda* (#:key tests? #:allow-other-keys)
              (when tests?
                (invoke "./ovms" "--version"))))
          (add-after 'install 'wrap-python
            (lambda _
              ;; ovms starts the embedded Python at every start.  The
              ;; Python nodes import pyovms, installed next to ovms, and
              ;; chat templates are rendered with Jinja2.
              (let ((site (string-append
                           "/lib/python"
                           #$(version-major+minor (package-version python))
                           "/site-packages")))
                (wrap-program (string-append #$output "/bin/ovms")
                  `("GUIX_PYTHONPATH" prefix
                    ,(map (lambda (dir) (string-append dir site))
                          (list #$output
                                #$(this-package-input "python-jinja2")
                                #$(this-package-input
                                   "python-markupsafe"))))))))
          (add-after 'wrap-python 'check-plugins
            ;; ovms loads the MediaPipe runtime and its plugins from lib/
            ;; with dlopen, and serves on without those it cannot load.
            ;; Start the installed ovms with a graph that needs the OpenCV
            ;; plugin and wait until it loaded the plugins and the graph.
            (lambda* (#:key tests? #:allow-other-keys)
              (when tests?
                (mkdir-p "check/opencv")
                (with-output-to-file "check/opencv/graph.pbtxt"
                  (lambda ()
                    (display "input_stream: \"in\"
output_stream: \"out\"
node {
  calculator: \"ColorConvertCalculator\"
  input_stream: \"RGB_IN:in\"
  output_stream: \"GRAY_OUT:out\"
}
")))
                (with-output-to-file "check/config.json"
                  (lambda ()
                    (display "{\"model_config_list\": [],
 \"mediapipe_config_list\":
 [{\"name\": \"opencv\", \"graph_path\": \"graph.pbtxt\"}]}")))
                (let* ((log (open-output-file "check/ovms.log"))
                       (pid (spawn (string-append #$output "/bin/ovms")
                                   '("ovms" "--rest_port" "7777"
                                     "--config_path" "check/config.json"
                                     "--log_level" "TRACE")
                                   #:output log #:error log))
                       (expected
                        '("Loaded MediaPipe runtime"
                          "LLM calculators plugin loaded"
                          "Python calculators plugin loaded"
                          "OpenCV calculators plugin loaded"
                          "opencv state changed to: AVAILABLE"))
                       (ready?
                        (lambda ()
                          (let ((text (call-with-input-file "check/ovms.log"
                                        get-string-all)))
                            (every (cut string-contains text <>)
                                   expected)))))
                  (let loop ((seconds 120))
                    (cond ((ready?)
                           (kill pid SIGTERM)
                           (waitpid pid))
                          ((or (zero? seconds)
                               (not (zero? (car (waitpid pid WNOHANG)))))
                           (false-if-exception (kill pid SIGKILL))
                           (display (call-with-input-file "check/ovms.log"
                                      get-string-all))
                           (error "ovms did not load its plugins"))
                          (else
                           (sleep 1)
                           (loop (- seconds 1))))))))))))
    (native-inputs (list pkg-config pybind11))
    (inputs (list abseil-cpp
                  bash-minimal
                  brotli
                  c-ares
                  curl
                  cxxopts
                  dr-libs
                  drogon-for-ovms
                  eigen
                  flatbuffers-23.5
                  fmt
                  glog
                  grpc
                  libgit2-for-ovms
                  libva
                  minimp4-for-ovms
                  minitrace
                  nlohmann-json
                  opencl-clhpp
                  opencl-headers
                  opencl-icd-loader
                  opencv
                  openh264
                  openssl
                  openvino
                  openvino-genai
                  openvino-tokenizers
                  prometheus-cpp
                  protobuf-6
                  python
                  python-jinja2
                  python-markupsafe
                  rapidjson
                  re2-next
                  spdlog
                  stb-image
                  stb-image-write
                  (list util-linux "lib")
                  zlib))
    ;; openvino loads the GPU and NPU drivers, but ovms does not propagate it.
    (native-search-paths (package-native-search-paths openvino))
    (supported-systems '("x86_64-linux"))
    (home-page "https://github.com/openvinotoolkit/model_server")
    (synopsis "Inference server for OpenVINO models")
    (description
     "OpenVINO Model Server (OVMS) serves models optimized with OpenVINO over
the KServe gRPC and REST APIs and over OpenAI-compatible endpoints for chat
and text completions, embeddings, reranking, image generation and speech.
Pipelines are described as MediaPipe graphs, whose nodes can be written in
Python.  It can pull models from Hugging Face.  This package is built without
cloud storage.")
    (license license:asl2.0)))

(define-public python-nncf
  (package
    (name "python-nncf")
    (version "3.4.0")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/openvinotoolkit/nncf")
             (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1skywpnwdnvnhw01wq8843l5sykxj8ma9li4zp7vjkp6n62jghiy"))))
    (build-system pyproject-build-system)
    (arguments
     (list
      ;; The backend tests need timm and models from the network.
      #:test-flags
      #~(list "tests/common" "-k"
              (string-join
               (list
                ;; networkx 3.4.2 cannot read DOT files with pydot 4.
                "not test_read_dot_file_gives_graph_with_colons"
                "not test_find_constant_subgraphs"
                "not test_remove_noop_operation_nodes"
                ;; openvino-telemetry is not packaged.
                "not test_telemetry_is_not_mocked_in_normal_conditions")
               " and "))
      #:phases
      #~(modify-phases %standard-phases
          (add-after 'unpack 'relax-requirements
            (lambda _
              ;; openvino-telemetry is imported optionally, with a stub as
              ;; fallback.  The ninja Python module is never imported; PyTorch
              ;; extensions only need the ninja command.
              (substitute* "pyproject.toml"
                ((".*\"(ninja|openvino-telemetry)[<>=].*") ""))))
          (add-before 'build 'set-version
            (lambda _
              ;; Otherwise the version is extended with the Git commit.
              (setenv "NNCF_RELEASE_BUILD" "1"))))))
    (propagated-inputs
     (list python-networkx
           python-numpy
           python-packaging
           python-psutil
           python-pydot
           python-rich
           python-safetensors
           python-scikit-learn
           python-scipy
           python-tabulate))
    (native-inputs
     (list python-pytest
           python-pytest-mock
           python-setuptools))
    (home-page "https://github.com/openvinotoolkit/nncf")
    (synopsis "Neural network compression framework")
    (description
     "NNCF provides algorithms for optimizing the inference of neural
networks, such as post-training quantization, weight compression and
quantization-aware training.  It supports models of OpenVINO, PyTorch and
ONNX.")
    (license license:asl2.0)))

(define-public python-openvino
  (package
    (inherit openvino)
    (name "python-openvino")
    ;; The output "developer" of openvino is for packages that build
    ;; against it, such as this one; the bindings need none.
    (outputs '("out"))
    (arguments
     ;; These arguments replace those of openvino instead of inheriting
     ;; them, so state again what applies here too.
     (list
      ;; As in openvino, as upstream recommends; debugging information
      ;; would be huge.
      #:build-type "Release"
      #:configure-flags
      #~(let ((developer (search-input-directory %build-inputs
                                                 "developer_package")))
          (list
           ;; The GNU installation layout, as in openvino.
           "-DCPACK_GENERATOR=CONDA-FORGE"
           ;; Build only the bindings, against the developer package of
           ;; openvino, instead of OpenVINO as a whole.
           (string-append "-DOpenVINODeveloperPackage_DIR="
                          developer "/cmake")
           ;; The headers of the developer package put their file names
           ;; into the module, for example for error messages.  Shorten
           ;; them, so that it does not keep a reference to the large
           ;; "developer" output, which is only needed at build time.
           (string-append "-DCMAKE_CXX_FLAGS=-ffile-prefix-map="
                          developer "=developer_package")
           ;; On by default if Python is found; stated, so that a missing
           ;; Python stops the build instead of leaving out the bindings.
           "-DENABLE_PYTHON=ON"
           ;; Install with CMake instead of building a wheel; the default
           ;; depends on whether the Python packages for wheels are found.
           "-DENABLE_WHEEL=OFF"))
      #:phases
      #~(modify-phases %standard-phases
          (add-after 'unpack 'chdir
            (lambda _
              ;; Build only the bindings, against the installed OpenVINO.
              (chdir "src/bindings/python")))
          (add-after 'chdir 'find-ittapi
            (lambda _
              ;; The developer package of openvino links to ittapi, but
              ;; does not call find_dependency for it; find it first.
              (substitute* "CMakeLists.txt"
                (("find_package\\(OpenVINODeveloperPackage REQUIRED\\)" all)
                 (string-append "find_package(ittapi REQUIRED)\n    "
                                all)))))
          (add-before 'configure 'set-version
            (lambda _
              ;; The module compares the build number that it is built
              ;; with, CI_BUILD_NUMBER, with that of libopenvino.so, and
              ;; refuses to load if they differ; use that of openvino.
              (setenv "CI_BUILD_NUMBER"
                      (string-append #$(package-version openvino)
                                     "-000-guix"))))
          (replace 'install
            (lambda _
              ;; The layout chosen with CPACK_GENERATOR leaves the Python
              ;; components out of the default installation, as
              ;; distributions install them separately; install the one
              ;; for this Python.
              (invoke "cmake" "--install" "." "--component"
                      (string-append
                       "pyopenvino_python"
                       #$(version-major+minor (package-version python))))
              ;; The model conversion API (convert_model), which the wheel
              ;; includes, is a separate CMake project in tools/ovc.
              (copy-recursively
               "../../../tools/ovc/openvino/tools/ovc"
               (string-append
                #$output "/lib/python"
                #$(version-major+minor (package-version python))
                "/site-packages/openvino/tools/ovc"))))
          (add-after 'install 'install-metadata
            (lambda _
              ;; Python packages that require openvino, such as
              ;; optimum-intel, look for the metadata of its wheel.
              (let ((dist-info
                     (string-append
                      #$output "/lib/python"
                      #$(version-major+minor (package-version python))
                      "/site-packages/openvino-"
                      #$(package-version openvino) ".dist-info")))
                (mkdir-p dist-info)
                (call-with-output-file (string-append dist-info "/METADATA")
                  (lambda (port)
                    (format port "Metadata-Version: 2.1~%Name: openvino~%")
                    (format port "Version: ~a~%"
                            #$(package-version openvino)))))))
          ;; The bindings have no CTest tests.  Instead, after installing,
          ;; check that the module loads, matches libopenvino.so, creates
          ;; a Core, and has the model conversion API.
          (delete 'check)
          (add-after 'install 'check
            (lambda* (#:key tests? #:allow-other-keys)
              (when tests?
                (setenv "GUIX_PYTHONPATH"
                        (string-append
                         #$output "/lib/python"
                         #$(version-major+minor (package-version python))
                         "/site-packages:" (getenv "GUIX_PYTHONPATH")))
                (invoke "python3" "-c"
                        (string-append "import openvino;"
                                       "print(openvino.get_version());"
                                       "openvino.Core();"
                                       "openvino.convert_model"))
                ;; Read a model with the ONNX frontend and run it, with the
                ;; Python module of ONNX loaded in the same process: both
                ;; register the ONNX protobuf descriptors, which must
                ;; happen only once.
                (invoke "python3" "-c"
                        (string-append
                         "import numpy as np, onnx, openvino as ov;"
                         "from onnx import helper as h, TensorProto as T;"
                         "v = lambda n: h.make_tensor_value_info"
                         "(n, T.FLOAT, [2]);"
                         "n = h.make_node('Relu', ['x'], ['y']);"
                         "g = h.make_graph([n], 'g', [v('x')], [v('y')]);"
                         "onnx.save(h.make_model(g, ir_version=8,"
                         " opset_imports=[h.make_opsetid('', 13)]),"
                         " 'relu.onnx');"
                         "m = ov.Core().compile_model('relu.onnx', 'CPU');"
                         "y = m(np.array([-1, 2], np.float32))[0];"
                         "assert list(y) == [0, 2], y"))))))))
    ;; onnx is for the check only.
    (native-inputs (list onnx pybind11 (list openvino "developer")))
    ;; The developer package of openvino links to ittapi and pugixml.
    (inputs (list ittapi openvino pugixml python))
    ;; The module imports numpy, for example to convert tensors.
    (propagated-inputs (list python-numpy))
    (synopsis "Python bindings for OpenVINO")
    (description
     "This package provides the Python API of OpenVINO, a toolkit for
optimizing and deploying deep learning models on CPUs, Intel GPUs and the NPU
of Intel CPUs.")
    (license license:asl2.0)))

(define-public python-optimum-intel
  (package
    (name "python-optimum-intel")
    (version "2.4.0")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/huggingface/optimum-intel")
             (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1nr0lbpwj3mhk2gdlihpax6nmlv545idr906h950mjaks50ijycr"))))
    (build-system pyproject-build-system)
    (arguments
     (list
      #:phases
      #~(modify-phases %standard-phases
          (replace 'check
            (lambda* (#:key tests? #:allow-other-keys)
              ;; The test suite needs models from the Hugging Face Hub.
              ;; Instead, check that the installed package loads with NNCF
              ;; and openvino-tokenizers, which it would leave out quietly,
              ;; and that optimum-cli has the command "export openvino".
              ;; Run in /tmp, so that Python imports the installed package
              ;; and not the one in the source tree.
              (when tests?
                (with-directory-excursion "/tmp"
                  (invoke "python3" "-c"
                          (string-append
                           "from optimum.intel import OVModelForCausalLM;"
                           "from optimum.intel.utils import import_utils"
                           " as u;"
                           "assert u.is_nncf_available();"
                           "assert u.is_openvino_tokenizers_available()"))
                  (invoke (string-append #$output "/bin/optimum-cli")
                          "export" "openvino" "--help"))))))))
    (propagated-inputs
     (list openvino-tokenizers
           python-huggingface-hub
           python-nncf
           python-openvino
           python-optimum
           python-pytorch
           python-requests
           python-torchvision
           python-transformers))
    (native-inputs (list python-setuptools))
    (home-page "https://github.com/huggingface/optimum-intel")
    (synopsis "OpenVINO backend for Hugging Face Optimum")
    (description
     "Optimum Intel connects Hugging Face Transformers and Diffusers with
OpenVINO.  It exports models to the OpenVINO format, compresses and quantizes
them with NNCF, and runs them through classes such as
@code{OVModelForCausalLM}, which replace their Transformers counterparts.  It
adds the @command{optimum-cli export openvino} command.")
    (license license:asl2.0)))

(define-public vc-intrinsics
  (package
    (inherit (@ (gnu packages oneapi) vc-intrinsics))
    (version "0.26.0")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/intel/vc-intrinsics")
             (commit (string-append "v" version))))
       (file-name (git-file-name "vc-intrinsics" version))
       (sha256
        (base32 "1rah6vlv9niqs8lmv21dlmjz7b60y2lc22wg3r2wnanfh4jrgb8l"))))
    ;; The latest LLVM; Intel Graphics Compiler and DPC++ build this
    ;; package from its source with their own LLVM.
    (inputs
     (modify-inputs inputs (replace "llvm" llvm-23)))))

(define-public xpumanager
  (package
    (name "xpumanager")
    (version "2.3.0")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/intel/xpumanager")
             (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1x73c79vqr26wn4x6iy1hscm890ai7acnwfzm7c8nczfcw3hn8rs"))))
    (build-system meson-build-system)
    (arguments
     (list
      #:configure-flags
      #~(list
         ;; Upstream sets werror=true, but GCC warns about the result of
         ;; write(2) even when a test casts it to void; keep that one a
         ;; warning.
         "-Dcpp_args=-Wno-error=unused-result"
         ;; Upstream leaves the unit tests out by default, as they need
         ;; doctest; it is a native input here.
         "-Dwith_tests=true")
      #:phases
      #~(modify-phases %standard-phases
          (add-after 'unpack 'fix-paths
            (lambda* (#:key inputs #:allow-other-keys)
              ;; The PCI ID database is not in /usr/share/hwdata, and
              ;; /bin/sh does not exist in the build environment; the
              ;; crash log tools and the collection of debug logs run
              ;; commands with "sh -c".
              (substitute* "oal/lin/pci_database.cpp"
                (("\"/usr/share/hwdata/pci.ids\"")
                 (string-append "\""
                                (search-input-file inputs
                                                   "share/hwdata/pci.ids")
                                "\"")))
              (substitute* "oal/lin/lin.cpp"
                (("\"/bin/sh\"")
                 (string-append "\"" (search-input-file inputs "bin/sh")
                                "\""))))))))
    (native-inputs (list cmake-minimal doctest pkg-config python))
    (inputs (list bash-minimal
                  cli11
                  curl
                  eudev
                  fmt
                  hwdata
                  `(,hwloc "lib")
                  igsc
                  level-zero/driver-path
                  libpciaccess
                  metee
                  nlohmann-json))
    ;; Let the loader find the driver, such as intel-compute-runtime, when
    ;; both are in the same profile.
    (native-search-paths
     (package-native-search-paths level-zero/driver-path))
    (home-page "https://github.com/intel/xpumanager")
    (synopsis "Monitoring and management tool for Intel GPUs")
    (description
     "XPU Manager monitors and manages Intel GPUs, both integrated and
discrete, such as the Arc and Data Center series.  Despite its name, it does
not handle NPUs or CPUs.  Its command @command{xpu-smi} shows the devices,
their firmware versions and topology, reports telemetry such as utilization,
power, frequency, temperature and memory use, and changes settings such as
power limits and frequency ranges.  It can also update the GPU firmware
through @code{libigsc}.")
    (license license:expat)))
