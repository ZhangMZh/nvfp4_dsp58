# SPDX-License-Identifier: MIT
cmake_minimum_required(VERSION 3.20)
project(dsp58_lowbit LANGUAGES NONE)

if(CMAKE_SOURCE_DIR STREQUAL CMAKE_BINARY_DIR)
    message(FATAL_ERROR "Use an out-of-source build: cmake -S . -B build -DPRECISION=NVFP4_BLOCK16")
endif()

set(ROOT "${CMAKE_CURRENT_SOURCE_DIR}")
set(BUILD "${CMAKE_CURRENT_BINARY_DIR}")
set(PART "xcv80-lsva4737-2MHP-e-S" CACHE STRING "AMD Versal device part")
set(PRECISION "NVFP4_BLOCK16" CACHE STRING
    "Quantization precision: NVFP4_BLOCK16, W2A16_GPTQ_G128, W1P58A16_BITNET, W3A16_GPTQ_G128, W1A16_BINARY_G256")
set(CLOCK_NS "" CACHE STRING "Clock period in nanoseconds (empty = precision default)")
option(INTERNAL_CREG "Use DSP58 internal CREG=1 when generating TWO24 SIMD RTL" OFF)

include("${ROOT}/cmake/PrecisionRegistry.cmake")
if(CLOCK_NS STREQUAL "")
    set(EFFECTIVE_CLOCK_NS "${DEFAULT_CLOCK_NS}")
else()
    set(EFFECTIVE_CLOCK_NS "${CLOCK_NS}")
endif()

message(STATUS
    "Configured precision=${PRECISION_NAME} slug=${PRECISION_SLUG} "
    "w_scale_group=${WEIGHT_SCALE_GROUP_SIZE} a_scale_group=${ACT_SCALE_GROUP_SIZE} "
    "compute_group=${COMPUTE_GROUP_SIZE} inline_scaling=${INLINE_BLOCK_SCALING} "
    "clock_ns=${EFFECTIVE_CLOCK_NS}")

find_package(Python3 3.9 REQUIRED COMPONENTS Interpreter)
find_program(SBT NAMES sbt)
find_program(VIVADO NAMES vivado HINTS "$ENV{XILINX_VIVADO}/bin")
find_program(VITIS_RUN NAMES vitis-run HINTS "$ENV{XILINX_VITIS}/bin")
if(VIVADO)
    get_filename_component(vivado_real "${VIVADO}" REALPATH)
    get_filename_component(vivado_bin "${vivado_real}" DIRECTORY)
    get_filename_component(vivado_hint "${vivado_bin}" DIRECTORY)
endif()
find_path(VIVADO_ROOT NAMES data/verilog/src/glbl.v
    HINTS "$ENV{XILINX_VIVADO}" "${vivado_hint}")
foreach(tool IN ITEMS xvlog xelab xsim)
    string(TOUPPER "${tool}" variable)
    find_program(${variable} NAMES "${tool}" HINTS "${VIVADO_ROOT}/bin")
endforeach()
find_program(GCC NAMES gcc)
set(CRT_LIBDIR "")
if(GCC)
    execute_process(COMMAND "${GCC}" -print-file-name=crt1.o
        OUTPUT_VARIABLE crt OUTPUT_STRIP_TRAILING_WHITESPACE)
    if(EXISTS "${crt}")
        get_filename_component(CRT_LIBDIR "${crt}" DIRECTORY)
    endif()
endif()

set(CONFIG "${BUILD}/config.cmake")
configure_file(cmake/Config.cmake.in "${CONFIG}" @ONLY)

set(VECTORS_DIR "${BUILD}/tests")
if(INPUT_STREAMS EQUAL 1)
    set(VECTOR_OUTPUTS "${VECTORS_DIR}/vectors.mem")
else()
    set(VECTOR_OUTPUTS "${VECTORS_DIR}/packets.mem" "${VECTORS_DIR}/expected.mem")
endif()

set(VECTOR_DEPS
    "${ROOT}/tests/${PRECISION_SLUG}/reference.py"
    "${ROOT}/tests/precision_registry.py"
    "${CONFIG}")
if(INPUT_STREAMS EQUAL 2)
    list(APPEND VECTOR_DEPS "${ROOT}/tests/bfp16_common.py")
endif()

add_custom_command(OUTPUT ${VECTOR_OUTPUTS}
    COMMAND "${CMAKE_COMMAND}" -E make_directory "${VECTORS_DIR}"
    COMMAND "${Python3_EXECUTABLE}" -B "${ROOT}/tests/${PRECISION_SLUG}/reference.py" "${VECTORS_DIR}"
    DEPENDS ${VECTOR_DEPS}
    COMMENT "Generating golden vectors for ${PRECISION_NAME}"
    VERBATIM)
add_custom_target(vectors DEPENDS ${VECTOR_OUTPUTS})

enable_testing()
add_test(NAME taxonomy COMMAND "${Python3_EXECUTABLE}" -B
    "${ROOT}/tests/test_taxonomy.py" -v)
add_test(NAME reference COMMAND "${Python3_EXECUTABLE}" -B
    "${ROOT}/tests/${PRECISION_SLUG}/test_reference.py" -v)

add_subdirectory(rtl)
add_subdirectory(hls)

add_custom_target(ip-check
    COMMAND "${CMAKE_COMMAND}" "-DCONFIG=${CONFIG}" -P "${ROOT}/cmake/CheckIP.cmake"
    DEPENDS rtl-ip hls-ip
    VERBATIM)
add_custom_target(dist
    COMMAND "${CMAKE_COMMAND}" "-DCONFIG=${CONFIG}" -P "${ROOT}/cmake/Dist.cmake"
    VERBATIM)
