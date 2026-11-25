# SPDX-License-Identifier: MIT
foreach(mode IN ITEMS csim synth cosim ip)
    add_custom_target(hls-${mode}
        COMMAND "${CMAKE_COMMAND}" "-DCONFIG=${CONFIG}" "-DMODE=${mode}"
            -P "${CMAKE_CURRENT_SOURCE_DIR}/scripts/run.cmake"
        DEPENDS vectors
        VERBATIM)
endforeach()
