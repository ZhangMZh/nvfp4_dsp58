# SPDX-License-Identifier: MIT
include("${CONFIG}")
require_tool(SBT)
set(work "${BUILD}/rtl-gen")
prepare_work("${work}")
set(modules ${PRECISION_SLUG}_core ${PRECISION_SLUG}_axis ${PRECISION_SLUG}_rtl)
set(extra "")
if(HAS_CREG_OPTION AND INTERNAL_CREG)
    set(extra " --internal-creg")
endif()
# sbt needs the Scala project as its cwd; keep its log under the build tree.
run_tool("${ROOT}/rtl/spinal" "${work}/generate" DSP58_GENERATION_PASS
    "${SBT}" -batch "runMain dsp58.Generate \"${work}/hdl\" --precision ${PRECISION_SLUG}${extra}")
file(MAKE_DIRECTORY "${ROOT}/rtl/generated/${PRECISION_SLUG}")
foreach(name IN LISTS modules)
    configure_file("${work}/hdl/${name}.sv"
        "${ROOT}/rtl/generated/${PRECISION_SLUG}/${name}.sv" COPYONLY)
endforeach()
