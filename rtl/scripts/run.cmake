# SPDX-License-Identifier: MIT
include("${CONFIG}")
require_tool(VIVADO)
prepare_work("${WORK}")
if(FLOW STREQUAL "implement")
    set(args
        "${ROOT}" "${WORK}" "${PART}" "${CLOCK_NS}"
        "${PRECISION_SLUG}" "${INPUT_STREAMS}"
        "${DSP_INT8_COUNT}" "${DSP_INT24_ONE58_COUNT}" "${DSP_INT24_TWO24_COUNT}"
        "${REQUIRE_ZERO_SRL}" "${SCOPE}")
elseif(FLOW STREQUAL "package")
    set(args
        "${ROOT}" "${WORK}" "${PART}" "${CLOCK_NS}"
        "${PRECISION_SLUG}" "${PRECISION_NAME}" "${INPUT_STREAMS}")
else()
    message(FATAL_ERROR "Unknown RTL flow: ${FLOW}")
endif()
run_tool("${WORK}" "${FLOW}" DSP58_FLOW_PASS
    "${VIVADO}" -mode batch -nojournal -source "${ROOT}/rtl/scripts/${FLOW}.tcl"
    -tclargs ${args})
if(FLOW STREQUAL "package")
    file(GLOB entries RELATIVE "${WORK}/ip" "${WORK}/ip/*")
    execute_process(COMMAND "${CMAKE_COMMAND}" -E tar cf "${WORK}/${PRECISION_SLUG}_axis.zip" --format=zip -- ${entries}
        WORKING_DIRECTORY "${WORK}/ip" COMMAND_ERROR_IS_FATAL ANY)
endif()
