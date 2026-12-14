# SPDX-License-Identifier: MIT
include("${CONFIG}")
require_tool(VIVADO)
prepare_work("${BUILD}/ip-check")
file(GLOB hls_archives "${BUILD}/hls-ip/project/solution/impl/ip/*.zip")
list(LENGTH hls_archives count)
if(NOT count EQUAL 1)
    message(FATAL_ERROR "Expected exactly one HLS IP archive, found ${count}")
endif()
set(rtl_archive "${BUILD}/rtl-ip/${PRECISION_SLUG}_axis.zip")
set(hls_archive "${hls_archives}")
foreach(kind IN ITEMS rtl hls)
    set(package "${BUILD}/ip-check/relocated/${kind}")
    prepare_work("${package}")
    file(ARCHIVE_EXTRACT INPUT "${${kind}_archive}" DESTINATION "${package}")
    set(work "${BUILD}/ip-check/${kind}")
    file(MAKE_DIRECTORY "${work}")
    set(zero_srl 0)
    if(kind STREQUAL "rtl")
        set(zero_srl ${REQUIRE_ZERO_SRL})
    endif()
    run_tool("${work}" reimport DSP58_FLOW_PASS
        "${VIVADO}" -mode batch -nojournal -source "${ROOT}/rtl/scripts/check_ip.tcl"
        -tclargs "${ROOT}" "${package}" "${work}" "${PART}" "${CLOCK_NS}"
        "${INPUT_STREAMS}" "${INPUT_WIDTH}" "${ACT_WIDTH}" "${WEIGHT_WIDTH}"
        "${OUTPUT_WIDTH}" "${DSP_INT8_COUNT}" "${DSP_INT24_ONE58_COUNT}"
        "${DSP_INT24_TWO24_COUNT}" "${zero_srl}")
endforeach()
