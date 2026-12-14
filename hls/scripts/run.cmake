# SPDX-License-Identifier: MIT
include("${CONFIG}")
require_tool(VITIS_RUN)
set(WORK "${BUILD}/hls-${MODE}")
prepare_work("${WORK}")

if(INPUT_STREAMS EQUAL 1)
    configure_file("${VECTORS}" "${WORK}/vectors.mem" COPYONLY)
elseif(INPUT_STREAMS EQUAL 2)
    configure_file("${PACKETS_FILE}" "${WORK}/packets.mem" COPYONLY)
    configure_file("${EXPECTED_FILE}" "${WORK}/expected.mem" COPYONLY)
else()
    message(FATAL_ERROR "Unsupported INPUT_STREAMS: ${INPUT_STREAMS}")
endif()

configure_file("${ROOT}/hls/scripts/${PRECISION_SLUG}.json.in" "${WORK}/${PRECISION_SLUG}.json" @ONLY)
file(WRITE "${WORK}/launch.tcl"
    "set argv [list {${ROOT}} {${WORK}} {${PART}} {${CLOCK_NS}} {${MODE}} {${PRECISION_SLUG}} {${INPUT_STREAMS}} {${HLS_TOP}} {${PRECISION_CFLAGS}}]\n"
    "source {${ROOT}/hls/scripts/run.tcl}\n")
run_tool("${WORK}" "${MODE}" DSP58_FLOW_PASS
    "${VITIS_RUN}" --mode hls --tcl "${WORK}/launch.tcl")

if(MODE STREQUAL "cosim")
    set(HLS_RTL "${WORK}/project/solution/syn/verilog")
    set(WORK "${WORK}/hls")
    set(KIND hls)
    include("${ROOT}/rtl/scripts/simulate.cmake")
elseif(MODE STREQUAL "ip")
    file(GLOB archives "${WORK}/project/solution/impl/ip/*.zip")
    list(LENGTH archives count)
    if(NOT count EQUAL 1)
        message(FATAL_ERROR "Expected exactly one HLS IP archive, found ${count}")
    endif()
    package_docs("${archives}" "${WORK}/archive")
endif()
