cmake_minimum_required(VERSION 2.6)

include (${CMAKE_CURRENT_LIST_DIR}/../../common.cmake)

# Include Paths
include_directories (.)
include_directories (${CMAKE_CURRENT_LIST_DIR}/include/)
include_directories (${CMAKE_CURRENT_LIST_DIR}/include/camera)
include_directories (${SYSTEM_INC_PATH}/system/core/include)

add_library( camera_metadata SHARED
    src/camera_metadata.c
    src/CameraMetadata.cpp
    src/VendorTagDescriptor.cpp
)

set (CAMERA_INCLUDE_HEADERS
    ${CMAKE_CURRENT_LIST_DIR}/include/camera/camera_metadata_hidden.h
    ${CMAKE_CURRENT_LIST_DIR}/include/camera/CameraMetadata.h
    ${CMAKE_CURRENT_LIST_DIR}/include/camera/VendorTagDescriptor.h
)

set (SYSTEM_INCLUDE_HEADERS
    ${CMAKE_CURRENT_LIST_DIR}/include/system/camera_metadata.h
    ${CMAKE_CURRENT_LIST_DIR}/include/system/camera_metadata_tags.h
    ${CMAKE_CURRENT_LIST_DIR}/include/system/camera_vendor_tags.h
)

install(FILES ${CAMERA_INCLUDE_HEADERS} DESTINATION include/camera )
install(FILES ${SYSTEM_INCLUDE_HEADERS} DESTINATION include/system )
install(TARGETS camera_metadata LIBRARY DESTINATION ${CMAKE_TARGET_DIR} )
