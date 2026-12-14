# SPDX-License-Identifier: MIT
include("${CONFIG}")
set(work "${BUILD}/dist")
prepare_work("${work}")
set(stage "${work}/dsp58_lowbit")
file(MAKE_DIRECTORY "${stage}")
foreach(name IN ITEMS CMakeLists.txt .gitignore .clang-format AGENTS.md LICENSE README.md)
    file(COPY "${ROOT}/${name}" DESTINATION "${stage}")
endforeach()
foreach(directory IN ITEMS cmake docs rtl hls tests)
    file(COPY "${ROOT}/${directory}" DESTINATION "${stage}"
        PATTERN "target" EXCLUDE
        PATTERN "project/project" EXCLUDE
        PATTERN "__pycache__" EXCLUDE
        PATTERN "*.pyc" EXCLUDE
        PATTERN ".bsp" EXCLUDE
        PATTERN ".metals" EXCLUDE
        PATTERN ".bloop" EXCLUDE)
endforeach()
execute_process(COMMAND "${CMAKE_COMMAND}" -E tar czf dsp58_lowbit-source.tar.gz -- dsp58_lowbit
    WORKING_DIRECTORY "${work}" COMMAND_ERROR_IS_FATAL ANY)
message(STATUS "Source package: ${work}/dsp58_lowbit-source.tar.gz")
