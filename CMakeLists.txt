cmake_minimum_required(VERSION 2.6)

project (camx-ext)

if (${TARGET_PLATFORM} STREQUAL "kona")
    set (CAMX_EXT_VERSION "9.0")
endif ()

set (CAMERA_METADATA_PATH    ${CMAKE_CURRENT_LIST_DIR}/${CAMX_EXT_VERSION}/camera_metadata)
set (CAMERA_LIBHW_PATH       ${CMAKE_CURRENT_LIST_DIR}/${CAMX_EXT_VERSION}/libhardware)
set (CAMERA_API_OUT_PATH     ${PROJECT_BINARY_DIR})

add_subdirectory (${CAMERA_METADATA_PATH} ${CAMERA_API_OUT_PATH}/camx-ext/camera_metadata)
add_subdirectory (${CAMERA_LIBHW_PATH}    ${CAMERA_API_OUT_PATH}/camx-ext/libhardware)
