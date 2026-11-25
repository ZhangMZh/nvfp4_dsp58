# SPDX-License-Identifier: MIT
include("${CONFIG}")
require_tool(VIVADO)
prepare_work("${WORK}")
set(args "${ROOT}" "${WORK}" "${PART}" "${CLOCK_NS}" ${BLOCK_SCALING})
if(DEFINED SCOPE AND NOT SCOPE STREQUAL "")
    list(APPEND args "${SCOPE}")
endif()
run_tool("${WORK}" "${FLOW}" DOT16_FLOW_PASS
    "${VIVADO}" -mode batch -nojournal -source "${ROOT}/rtl/scripts/${FLOW}.tcl"
    -tclargs ${args})
if(FLOW STREQUAL "package")
    file(GLOB entries RELATIVE "${WORK}/ip" "${WORK}/ip/*")
    execute_process(COMMAND "${CMAKE_COMMAND}" -E tar cf "${WORK}/${RTL_FAMILY}_axis.zip" --format=zip -- ${entries}
        WORKING_DIRECTORY "${WORK}/ip" COMMAND_ERROR_IS_FATAL ANY)
endif()
