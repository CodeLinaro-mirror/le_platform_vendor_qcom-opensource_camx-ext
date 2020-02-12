cmake_minimum_required(VERSION 2.6)

include (${CMAKE_CURRENT_LIST_DIR}/../../common.cmake)

set (LIBHW_INCLUDE_HEADERS
    ${CMAKE_CURRENT_LIST_DIR}/include/hardware/hardware.h
    ${CMAKE_CURRENT_LIST_DIR}/include/hardware/gralloc.h
    ${CMAKE_CURRENT_LIST_DIR}/include/hardware/gralloc1.h
    ${CMAKE_CURRENT_LIST_DIR}/include/hardware/graphics-base-v1.2.h
    ${CMAKE_CURRENT_LIST_DIR}/include/hardware/gr_priv_handle.h
    ${CMAKE_CURRENT_LIST_DIR}/include/hardware/fb.h
    ${CMAKE_CURRENT_LIST_DIR}/include/hardware/sensors.h
    ${CMAKE_CURRENT_LIST_DIR}/include/hardware/power.h
    ${CMAKE_CURRENT_LIST_DIR}/include/hardware/camera_common.h
    ${CMAKE_CURRENT_LIST_DIR}/include/hardware/camera3.h
)

install(FILES ${LIBHW_INCLUDE_HEADERS} DESTINATION include/hardware )