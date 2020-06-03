find_path (SYSTEM_INC_PATH pthread.h)
if (SYSTEM_INC_PATH)
    include_directories (${SYSTEM_INC_PATH})
endif()

if(NOT DEFINED CMAKE_TARGET_DIR)
        set(CMAKE_TARGET_DIR /usr/lib)
endif()

set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -std=c++14 -lstdc++ -lpthread -lrt -lm -lglib-2.0")
set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -std=c99 -lstdc -lpthread -lrt -lm -lglib-2.0")

if (DEFINED BACKTRACE_ENABLE)
    set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -O0 -g -rdynamic -funwind-tables -fexceptions")
    set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -O0 -g -rdynamic -funwind-tables -fexceptions")
endif()
