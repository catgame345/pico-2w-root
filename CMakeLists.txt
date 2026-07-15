cmake_minimum_required(VERSION 3.13)

# Debe ir ANTES del include de pico_sdk_init.cmake
set(PICO_BOARD pico2_w CACHE STRING "Board type")

# Inicializa el SDK de la Pico
include($ENV{PICO_SDK_PATH}/pico_sdk_init.cmake)

project(pico2w_blink_cpp C CXX ASM)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_C_STANDARD 11)
set(PICOTOOL_FORCE_FETCH_FROM_GIT 1)

pico_sdk_init()

add_executable(main main.cpp)

target_link_libraries(main pico_stdlib pico_cyw43_arch_none)

pico_add_extra_outputs(main)
