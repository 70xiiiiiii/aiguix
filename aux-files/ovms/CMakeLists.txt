# CMake build for OpenVINO Model Server and the parts of MediaPipe that it
# uses, replacing the upstream Bazel build for GNU Guix.
#
# It reproduces the Linux build of upstream with MediaPipe and Python and
# without cloud storage: the ovms executable, the MediaPipe runtime and the
# plugins that ovms loads with dlopen.  bazel-targets.py translates the
# BUILD files below src/ into one library per Bazel target; this file
# builds MediaPipe, maps the dependencies outside src/ to packages and links
# the artifacts.

cmake_minimum_required(VERSION 3.27)
project(ovms LANGUAGES C CXX)

set(OVMS_SOURCE_DIR "${CMAKE_CURRENT_SOURCE_DIR}" CACHE PATH
  "OpenVINO Model Server source tree")
set(MEDIAPIPE_SOURCE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/mediapipe" CACHE PATH
  "MediaPipe source tree, with the diffs of third_party/mediapipe")
set(MODEL_API_INCLUDE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/model_api/include"
  CACHE PATH "Headers of the adapters of OpenVINO Model API")

get_filename_component(MEDIAPIPE_SOURCE_DIR "${MEDIAPIPE_SOURCE_DIR}" ABSOLUTE)
if(NOT EXISTS "${MEDIAPIPE_SOURCE_DIR}/mediapipe/framework")
  message(FATAL_ERROR "MEDIAPIPE_SOURCE_DIR must point to MediaPipe")
endif()

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_POSITION_INDEPENDENT_CODE ON)

find_package(Threads REQUIRED)
find_package(PkgConfig REQUIRED)
find_package(absl CONFIG REQUIRED)
find_package(Protobuf CONFIG REQUIRED)
find_package(gRPC CONFIG REQUIRED)
find_package(re2 CONFIG REQUIRED)
find_package(glog CONFIG REQUIRED)
find_package(OpenCV REQUIRED COMPONENTS core imgproc imgcodecs)
find_package(Eigen3 REQUIRED)
find_package(OpenVINO REQUIRED COMPONENTS Runtime)
find_package(OpenVINOGenAI REQUIRED)
# gRPC adds a Findc-ares.cmake that would define c-ares::cares a second
# time when Trantor, used by Drogon, looks for c-ares.
list(FILTER CMAKE_MODULE_PATH EXCLUDE REGEX "/grpc/modules$")
find_package(Drogon CONFIG REQUIRED)
find_package(prometheus-cpp CONFIG REQUIRED)
find_package(spdlog CONFIG REQUIRED)
find_package(fmt CONFIG REQUIRED)
find_package(cxxopts CONFIG REQUIRED)
find_package(nlohmann_json CONFIG REQUIRED)
# RapidJSONConfig.cmake is too old for CMake 4; the library is header-only.
find_path(RAPIDJSON_INCLUDE_DIR rapidjson/rapidjson.h REQUIRED)
find_package(CURL REQUIRED)
find_package(OpenSSL REQUIRED)
find_package(OpenCL REQUIRED)
pkg_check_modules(LIBGIT2 REQUIRED IMPORTED_TARGET libgit2)
pkg_check_modules(LIBVA REQUIRED IMPORTED_TARGET libva)
pkg_check_modules(OPENH264 REQUIRED IMPORTED_TARGET openh264)
pkg_check_modules(UUID REQUIRED IMPORTED_TARGET uuid)
find_library(MINITRACE_LIBRARY minitrace REQUIRED)
find_path(MINITRACE_INCLUDE_DIR minitrace.h REQUIRED)
find_path(DR_LIBS_INCLUDE_DIR dr_wav.h REQUIRED)
find_path(STB_INCLUDE_DIR stb_image.h REQUIRED)
# MP4 demuxer for video inputs of LLMs; openh264 decodes the frames.
find_path(MINIMP4_INCLUDE_DIR minimp4.h REQUIRED)
# OVMS includes the headers of openh264 by their names alone.
find_path(OPENH264_INCLUDE_DIR codec_api.h PATH_SUFFIXES wels REQUIRED)
# Python nodes in MediaPipe graphs and chat templates rendered with Jinja2.
find_package(Python3 REQUIRED COMPONENTS Interpreter Development.Embed
  Development.Module)
find_package(pybind11 CONFIG REQUIRED)

set(GEN_DIR "${CMAKE_CURRENT_BINARY_DIR}/gen")
file(MAKE_DIRECTORY "${GEN_DIR}")

# Options that .bazelrc gives to every compilation.
add_compile_definitions(
  MEDIAPIPE_DISABLE_GPU=1
  OVMS_DUMP_TO_FILE=0
  GLOG_USE_GLOG_EXPORT)
add_compile_options(-Wno-deprecated-declarations)
# Like Bazel's optimized build: put functions and data in sections of their
# own, so that ovms can drop unused ones, among them explicit template
# instantiations that refer to specializations defined elsewhere.
add_compile_options(-ffunction-sections -fdata-sections)

### Header-only dependencies

foreach(dep RAPIDJSON MINITRACE DR_LIBS STB MINIMP4 OPENH264 MODEL_API)
  string(TOLOWER "${dep}" name)
  add_library(ovms_dep_${name} INTERFACE)
  target_include_directories(ovms_dep_${name} INTERFACE
    "${${dep}_INCLUDE_DIR}")
endforeach()
target_link_libraries(ovms_dep_minitrace INTERFACE "${MINITRACE_LIBRARY}")
target_link_libraries(ovms_dep_openh264 INTERFACE PkgConfig::OPENH264)
target_link_libraries(ovms_dep_model_api INTERFACE openvino::runtime)

### MediaPipe

# Compile PROTOS (paths relative to ROOT) into C++ sources in GEN_DIR and
# return the generated sources in OUT; GRPC lists those with services.
function(ovms_protoc out root)
  cmake_parse_arguments(ARG "" "" "PROTOS;GRPC" ${ARGN})
  set(srcs)
  foreach(proto IN LISTS ARG_PROTOS)
    string(REGEX REPLACE "\\.proto$" "" stem "${proto}")
    set(outputs "${GEN_DIR}/${stem}.pb.cc" "${GEN_DIR}/${stem}.pb.h")
    set(plugin)
    if(proto IN_LIST ARG_GRPC)
      list(APPEND outputs
        "${GEN_DIR}/${stem}.grpc.pb.cc" "${GEN_DIR}/${stem}.grpc.pb.h")
      set(plugin "--grpc_out=${GEN_DIR}"
        "--plugin=protoc-gen-grpc=$<TARGET_FILE:gRPC::grpc_cpp_plugin>")
    endif()
    add_custom_command(
      OUTPUT ${outputs}
      COMMAND protobuf::protoc "-I${root}" "-I${MEDIAPIPE_SOURCE_DIR}"
              "--cpp_out=${GEN_DIR}" ${plugin} "${proto}"
      WORKING_DIRECTORY "${root}"
      DEPENDS "${root}/${proto}" protobuf::protoc gRPC::grpc_cpp_plugin
      VERBATIM)
    list(FILTER outputs INCLUDE REGEX "\\.cc$")
    list(APPEND srcs ${outputs})
  endforeach()
  set(${out} ${srcs} PARENT_SCOPE)
endfunction()

# Return the files in LIST that do not define main().
function(ovms_without_main out)
  set(result)
  foreach(file IN LISTS ARGN)
    file(STRINGS "${file}" mains REGEX "^int main\\(")
    if(NOT mains)
      list(APPEND result "${file}")
    endif()
  endforeach()
  set(${out} ${result} PARENT_SCOPE)
endfunction()

file(GLOB_RECURSE MP_PROTOS RELATIVE "${MEDIAPIPE_SOURCE_DIR}"
  "${MEDIAPIPE_SOURCE_DIR}/mediapipe/framework/*.proto"
  "${MEDIAPIPE_SOURCE_DIR}/mediapipe/calculators/*.proto"
  "${MEDIAPIPE_SOURCE_DIR}/mediapipe/gpu/*.proto"
  "${MEDIAPIPE_SOURCE_DIR}/mediapipe/util/*.proto")
# The Geti protos define the KServe messages a second time.
list(FILTER MP_PROTOS EXCLUDE REGEX
  "test|/calculators/(tensorflow|openvino|ovms|geti)/")
# It imports the protos of MediaPipe Tasks, which are not built.
list(FILTER MP_PROTOS EXCLUDE REGEX
  "/tensor/sentencepiece_preprocessor_calculator\\.proto$")
ovms_protoc(MP_PROTO_SRCS "${MEDIAPIPE_SOURCE_DIR}" PROTOS ${MP_PROTOS})
# The targets of OVMS include the headers of these protos, and not all of
# them name MediaPipe as a dependency: generate them first.
add_custom_target(mediapipe_protos DEPENDS ${MP_PROTO_SRCS})

# All generated protos, of MediaPipe and of OVMS, in one shared library.
# Upstream links Protobuf statically into the executable and into each
# plugin; Guix has a shared libprotobuf with a single registry of
# descriptors and extensions, which aborts when a proto is registered a
# second time.  The executable and the plugins all take the protos from
# here.
add_library(ovms_protos SHARED ${MP_PROTO_SRCS})
add_dependencies(ovms_protos mediapipe_protos)
target_include_directories(ovms_protos PUBLIC
  "${MEDIAPIPE_SOURCE_DIR}" "${GEN_DIR}")
target_link_libraries(ovms_protos PUBLIC protobuf::libprotobuf gRPC::grpc++)
set_target_properties(ovms_protos PROPERTIES INSTALL_RPATH "$ORIGIN")
install(TARGETS ovms_protos LIBRARY DESTINATION lib)

# The framework, as an archive: ovms takes only the parts that it uses,
# the MediaPipe runtime takes all of it, as Bazel's alwayslink would.
file(GLOB_RECURSE MP_SRCS
  "${MEDIAPIPE_SOURCE_DIR}/mediapipe/framework/*.cc")
list(FILTER MP_SRCS EXCLUDE REGEX
  "test|gl[^/]*\\.cc$|android|apple|metal|/motion/|_ios|_template\\.cc$")
# Bazel uses the std::thread thread pool only on Windows.
list(FILTER MP_SRCS EXCLUDE REGEX "threadpool_std_thread_impl\\.cc$")
# Debugging helpers that need Halide; nothing in MediaPipe or OVMS uses them.
list(FILTER MP_SRCS EXCLUDE REGEX "/framework/debug/")
ovms_without_main(MP_SRCS ${MP_SRCS})
# Used by the framework, also without GPU support, and by the calculators.
foreach(file
    gpu/gpu_buffer.cc gpu/gpu_buffer_format.cc gpu/gpu_buffer_storage.cc
    gpu/gpu_buffer_storage_image_frame.cc
    util/cpu_util.cc util/header_util.cc
    util/resource_util.cc util/resource_util_default.cc
    util/label_map_util.cc util/str_util.cc util/sync_wait.cc)
  list(APPEND MP_SRCS "${MEDIAPIPE_SOURCE_DIR}/mediapipe/${file}")
endforeach()

add_library(mediapipe_framework STATIC ${MP_SRCS})
target_include_directories(mediapipe_framework PUBLIC
  "${MEDIAPIPE_SOURCE_DIR}" "${GEN_DIR}")
target_compile_definitions(mediapipe_framework PUBLIC
  MEDIAPIPE_DISABLE_GPU=1 GLOG_USE_GLOG_EXPORT)
# The libraries that MediaPipe links, also for the calculators that take
# the framework from the MediaPipe runtime.
set(MEDIAPIPE_LIBRARIES
  ovms_protos
  absl::base absl::log absl::log_internal_check_op absl::log_initialize
  absl::status absl::statusor absl::strings absl::str_format
  absl::flat_hash_map absl::flat_hash_set absl::node_hash_map
  absl::synchronization absl::time absl::flags absl::flags_parse
  absl::any_invocable absl::cord absl::random_random absl::span
  protobuf::libprotobuf glog::glog re2::re2
  ${OpenCV_LIBS} Eigen3::Eigen Threads::Threads)
target_link_libraries(mediapipe_framework PUBLIC ${MEDIAPIPE_LIBRARIES})

# The calculators that OVMS registers in the MediaPipe runtime, as listed
# in third_party/mediapipe_calculators/BUILD.  Those that need LiteRT or
# crash when glog starts are left out there too.
file(GLOB MP_CORE_CALCULATORS
  "${MEDIAPIPE_SOURCE_DIR}/mediapipe/calculators/core/*.cc")
list(FILTER MP_CORE_CALCULATORS EXCLUDE REGEX "test")
list(FILTER MP_CORE_CALCULATORS EXCLUDE REGEX
  "/(concatenate_vector|split_vector|end_loop)_calculator\\.cc$")
list(FILTER MP_CORE_CALCULATORS EXCLUDE REGEX
  "/clip_detection_vector_size_calculator\\.cc$")
set(MP_CALCULATORS ${MP_CORE_CALCULATORS})
foreach(file
    calculators/util/detection_label_id_to_text_calculator.cc
    calculators/util/detections_to_render_data_calculator.cc
    calculators/util/non_max_suppression_calculator.cc
    calculators/image/image_clone_calculator.cc
    calculators/image/image_properties_calculator.cc)
  list(APPEND MP_CALCULATORS "${MEDIAPIPE_SOURCE_DIR}/mediapipe/${file}")
endforeach()
# framework/tool:sink, which the list names too, is part of the framework.
add_library(mediapipe_calculators OBJECT ${MP_CALCULATORS})
target_link_libraries(mediapipe_calculators PUBLIC mediapipe_framework)

# The calculators that need OpenCV, which upstream builds into the plugin
# libovms_opencv_calculators.so.
set(MP_OPENCV_CALCULATORS)
foreach(file
    calculators/util/annotation_overlay_calculator.cc
    calculators/image/color_convert_calculator.cc
    calculators/image/opencv_encoded_image_to_image_frame_calculator.cc
    calculators/image/opencv_image_encoder_calculator.cc
    calculators/image/opencv_put_text_calculator.cc
    calculators/image/image_transformation_calculator.cc
    calculators/image/image_cropping_calculator.cc
    calculators/image/segmentation_smoothing_calculator.cc
    calculators/image/warp_affine_calculator.cc
    calculators/tensor/image_to_tensor_calculator.cc
    # Helpers of these calculators.
    util/annotation_renderer.cc
    calculators/image/affine_transformation_runner_opencv.cc
    calculators/tensor/image_to_tensor_converter_opencv.cc
    calculators/tensor/image_to_tensor_utils.cc)
  list(APPEND MP_OPENCV_CALCULATORS
    "${MEDIAPIPE_SOURCE_DIR}/mediapipe/${file}")
endforeach()
add_library(mediapipe_opencv_calculators OBJECT ${MP_OPENCV_CALCULATORS})
target_link_libraries(mediapipe_opencv_calculators PUBLIC
  "$<COMPILE_ONLY:mediapipe_framework>" ${MEDIAPIPE_LIBRARIES})
add_dependencies(mediapipe_opencv_calculators mediapipe_protos)

### Targets of the Bazel build

# Map the Bazel label LABEL of a dependency outside src/ to CMake targets.
function(ovms_external out label)
  # The calculators are object libraries, which the artifacts that need
  # them take as a whole (see below).  The plugin with the calculators
  # that need OpenCV takes the framework from the MediaPipe runtime, as
  # runtime_plugin_deps does in src/lib/BUILD.
  if(label STREQUAL "@mediapipe_calculators//:opencv_calculators")
    set(result "$<COMPILE_ONLY:mediapipe_framework>" ${MEDIAPIPE_LIBRARIES})
  elseif(label MATCHES "^@mediapipe(_calculators)?//")
    set(result mediapipe_framework)
  elseif(label MATCHES "^@com_google_absl//absl/([a-z_]+)(:([a-z_]+))?$")
    if(CMAKE_MATCH_3)
      set(result absl::${CMAKE_MATCH_3})
    else()
      set(result absl::${CMAKE_MATCH_1})
    endif()
  elseif(label STREQUAL "//third_party:openvino")
    set(result openvino::runtime)
  elseif(label STREQUAL "//third_party:genai")
    set(result openvino::genai)
  elseif(label STREQUAL "//third_party:curl")
    set(result CURL::libcurl)
  elseif(label STREQUAL "//third_party:opencv")
    set(result ${OpenCV_LIBS})
  elseif(label STREQUAL "//third_party:python3")
    set(result Python3::Python)
  elseif(label STREQUAL "@com_google_protobuf//:protobuf")
    set(result protobuf::libprotobuf)
  elseif(label STREQUAL "@com_github_grpc_grpc//:grpc++")
    set(result gRPC::grpc++)
  elseif(label STREQUAL "@com_github_tencent_rapidjson//:rapidjson")
    set(result ovms_dep_rapidjson)
  elseif(label STREQUAL "@com_github_gabime_spdlog//:spdlog")
    set(result spdlog::spdlog)
  elseif(label STREQUAL "@fmtlib")
    set(result fmt::fmt)
  elseif(label STREQUAL "@com_github_jarro2783_cxxopts//:cxxopts")
    set(result cxxopts::cxxopts)
  elseif(label STREQUAL "@com_github_jupp0r_prometheus_cpp//core")
    set(result prometheus-cpp::core)
  elseif(label STREQUAL "@drogon//:drogon_cmake")
    set(result Drogon::Drogon)
  elseif(label STREQUAL "@libgit2_engine//:libgit2_engine")
    set(result PkgConfig::LIBGIT2)
  elseif(label STREQUAL "@boringssl//:ssl")
    set(result OpenSSL::SSL OpenSSL::Crypto)
  elseif(label STREQUAL "@nlohmann_json//:json")
    set(result nlohmann_json::nlohmann_json)
  elseif(label STREQUAL "@eigen//:eigen3")
    set(result Eigen3::Eigen)
  elseif(label STREQUAL "@stb//:image")
    set(result ovms_dep_stb)
  elseif(label STREQUAL "@dr_libs//:dr")
    set(result ovms_dep_dr_libs)
  elseif(label STREQUAL "@minitrace//:trace")
    set(result ovms_dep_minitrace)
  elseif(label STREQUAL "@minimp4//:minimp4")
    set(result ovms_dep_minimp4)
  elseif(label STREQUAL "@openh264//:decoder")
    set(result ovms_dep_openh264)
  elseif(label STREQUAL "@model_api//:inference_adapter_headers")
    set(result ovms_dep_model_api)
  elseif(label STREQUAL "@pybind11//:pybind11")
    # With the headers of Python, without linking to libpython.
    set(result pybind11::headers Python3::Module)
  elseif(label STREQUAL "@pybind11//:pybind11_embed")
    set(result pybind11::embed)
  elseif(label STREQUAL "//:ovms_dependencies")
    # The libraries that BUILD.bazel lists without cloud storage.
    set(result ovms_dep_minitrace gRPC::grpc++ ovms_dep_rapidjson
      spdlog::spdlog cxxopts::cxxopts openvino::runtime CURL::libcurl
      prometheus-cpp::core)
  else()
    message(FATAL_ERROR "No package for the Bazel dependency ${label}")
  endif()
  set(${out} ${result} PARENT_SCOPE)
endfunction()

# Map the library NAME of an -lNAME link option to CMake targets.
function(ovms_link_option out name)
  if(name STREQUAL "OpenCL")
    set(result OpenCL::OpenCL)
  elseif(name STREQUAL "uuid")
    set(result PkgConfig::UUID)
  elseif(name STREQUAL "ssl")
    set(result OpenSSL::SSL)
  elseif(name STREQUAL "crypto")
    set(result OpenSSL::Crypto)
  elseif(name MATCHES "^(xml2|stdc\\+\\+fs)$")
    # Not used by OVMS itself; std::filesystem is part of libstdc++.
    set(result)
  else()
    message(FATAL_ERROR "No package for the link option -l${name}")
  endif()
  set(${out} ${result} PARENT_SCOPE)
endfunction()

# Return DEPS with the labels of external dependencies mapped to targets.
function(ovms_map_dependencies out)
  set(result)
  foreach(dep IN LISTS ARGN)
    if(dep MATCHES "^[@/]")
      ovms_external(mapped "${dep}")
      list(APPEND result ${mapped})
    else()
      list(APPEND result ${dep})
    endif()
  endforeach()
  set(${out} ${result} PARENT_SCOPE)
endfunction()

# Options of Bazel that do not apply here: warnings are not errors, and
# link options given as compile options have no effect.
function(ovms_compile_options out)
  set(result)
  foreach(option IN LISTS ARGN)
    if(option MATCHES "^-Werror|^-Wl,")
      continue()
    elseif(option MATCHES "^-I(.*)")
      list(APPEND result "-I${OVMS_SOURCE_DIR}/${CMAKE_MATCH_1}")
    else()
      list(APPEND result "${option}")
    endif()
  endforeach()
  set(${out} ${result} PARENT_SCOPE)
endfunction()

# A cc_library of Bazel: an archive, or an object library for alwayslink.
function(ovms_cc_library id kind)
  cmake_parse_arguments(ARG "" ""
    "SOURCES;OPTIONS;DEFINES;PUBLIC_DEFINES;INCLUDES;LIBS;DEPS" ${ARGN})
  list(TRANSFORM ARG_SOURCES PREPEND "${OVMS_SOURCE_DIR}/")
  ovms_map_dependencies(deps ${ARG_DEPS})
  foreach(name IN LISTS ARG_LIBS)
    ovms_link_option(mapped "${name}")
    list(APPEND deps ${mapped})
  endforeach()
  if(NOT ARG_SOURCES)
    add_library(${id} INTERFACE)
    target_link_libraries(${id} INTERFACE ovms_settings ${deps})
    target_compile_definitions(${id} INTERFACE ${ARG_PUBLIC_DEFINES})
    return()
  endif()
  add_library(${id} ${kind} ${ARG_SOURCES})
  add_dependencies(${id} mediapipe_protos)
  ovms_compile_options(options ${ARG_OPTIONS})
  target_compile_options(${id} PRIVATE ${options})
  target_compile_definitions(${id} PRIVATE ${ARG_DEFINES}
    PUBLIC ${ARG_PUBLIC_DEFINES})
  foreach(dir IN LISTS ARG_INCLUDES)
    target_include_directories(${id} PUBLIC "${OVMS_SOURCE_DIR}/${dir}")
  endforeach()
  target_link_libraries(${id} PUBLIC ovms_settings ${deps})
endfunction()

# A proto_library or mediapipe_proto_library of Bazel.
function(ovms_proto_library id)
  cmake_parse_arguments(ARG "" "" "PROTOS;GRPC;DEPS" ${ARGN})
  ovms_protoc(srcs "${OVMS_SOURCE_DIR}" PROTOS ${ARG_PROTOS}
    GRPC ${ARG_GRPC})
  ovms_map_dependencies(deps ${ARG_DEPS})
  # The generated sources go into ovms_protos (see above).
  target_sources(ovms_protos PRIVATE ${srcs})
  add_library(${id} INTERFACE)
  target_link_libraries(${id} INTERFACE ovms_settings ovms_protos ${deps})
endfunction()

# What every target of OVMS sees: the source tree, as Bazel's includes, and
# the generated protos.
add_library(ovms_settings INTERFACE)
target_include_directories(ovms_settings INTERFACE
  "${OVMS_SOURCE_DIR}" "${GEN_DIR}" "${MEDIAPIPE_SOURCE_DIR}")
target_compile_definitions(ovms_settings INTERFACE CLOUD_DISABLE=1)

set(OVMS_ARTIFACTS
  ovms=//src:ovms
  mediapipe_runtime=//src:ovms_mediapipe_runtime_shared
  llm_calculators=//src/lib:ovms_llm_calculators
  ovmspython=//src/python:libovmspython.so
  python_calculators=//src/python:libpython_calculators.so
  opencv_calculators=//src/lib:libovms_opencv_calculators.so
  opencv_image_decoder=//src/image_utils:libovms_opencv_image_decoder.so
  pyovms=//src/python/binding:pyovms)
execute_process(
  COMMAND "${Python3_EXECUTABLE}"
          "${CMAKE_CURRENT_SOURCE_DIR}/bazel-targets.py"
          "${OVMS_SOURCE_DIR}" "${CMAKE_CURRENT_BINARY_DIR}/targets.cmake"
          ${OVMS_ARTIFACTS}
  COMMAND_ERROR_IS_FATAL ANY)
include("${CMAKE_CURRENT_BINARY_DIR}/targets.cmake")

### Artifacts

# Link the libraries of Bazel targets in OVMS_ARTIFACT_<NAME> into TARGET:
# all objects of the object libraries, and the archives.
function(ovms_link_artifact target name)
  foreach(id IN LISTS OVMS_ARTIFACT_${name})
    get_target_property(type ${id} TYPE)
    if(type STREQUAL "OBJECT_LIBRARY")
      target_sources(${target} PRIVATE $<TARGET_OBJECTS:${id}>)
    endif()
  endforeach()
  target_link_libraries(${target} PRIVATE ${OVMS_ARTIFACT_${name}})
endfunction()

add_executable(ovms)
ovms_link_artifact(ovms ovms)
target_link_options(ovms PRIVATE -Wl,--gc-sections
  -Wl,--no-copy-dt-needed-entries
  # The plugins resolve symbols of the host against the executable.
  -Wl,--export-dynamic)
set_target_properties(ovms PROPERTIES INSTALL_RPATH "$ORIGIN/../lib")

# Plugins, loaded with dlopen; they resolve symbols of the host at run time.
function(ovms_plugin target name)
  add_library(${target} SHARED)
  ovms_link_artifact(${target} ${name})
  target_link_options(${target} PRIVATE -Wl,--allow-shlib-undefined)
  set_target_properties(${target} PROPERTIES INSTALL_RPATH "$ORIGIN")
  install(TARGETS ${target} LIBRARY DESTINATION lib)
endfunction()

ovms_plugin(ovms_mediapipe_runtime_shared mediapipe_runtime)
# The runtime registers all calculators and stream handlers of MediaPipe.
# The Bazel targets link mediapipe_framework as an archive already, so take
# all of it with options rather than with the WHOLE_ARCHIVE feature.
target_sources(ovms_mediapipe_runtime_shared PRIVATE
  $<TARGET_OBJECTS:mediapipe_calculators>)
target_link_options(ovms_mediapipe_runtime_shared PRIVATE
  "LINKER:--whole-archive" "$<TARGET_FILE:mediapipe_framework>"
  "LINKER:--no-whole-archive")
ovms_plugin(ovms_llm_calculators llm_calculators)
ovms_plugin(ovmspython ovmspython)
ovms_plugin(python_calculators python_calculators)
ovms_plugin(ovms_opencv_calculators opencv_calculators)
target_sources(ovms_opencv_calculators PRIVATE
  $<TARGET_OBJECTS:mediapipe_opencv_calculators>)
ovms_plugin(ovms_opencv_image_decoder opencv_image_decoder)

install(TARGETS ovms RUNTIME DESTINATION bin)

# The Python module that the Python nodes import to exchange tensors with
# OVMS.
pybind11_add_module(pyovms MODULE)
ovms_link_artifact(pyovms pyovms)
set(OVMS_PYTHON_DIR
  "lib/python${Python3_VERSION_MAJOR}.${Python3_VERSION_MINOR}/site-packages"
  CACHE PATH "Installation directory of the Python module pyovms")
install(TARGETS pyovms LIBRARY DESTINATION "${OVMS_PYTHON_DIR}")
