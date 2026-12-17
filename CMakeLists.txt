cmake_minimum_required(VERSION 3.16)
project(Studentai LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

add_executable(studentai
    v0.1_projektas.cpp
    funkcijos.cpp
    funkcijos.h
    studentas.h
    zmogus.h
    studentas.cpp
)
if(MSVC)
    target_compile_options(studentai PRIVATE /W4 /utf-8)
else()
    target_compile_options(studentai PRIVATE
    "$<$<COMPILE_LANGUAGE:CXX>:-O2;-Wall;-Wextra;-Wpedantic>"
)
endif()

install(TARGETS studentai RUNTIME DESTINATION bin)

add_executable(studentas_demo
    demonstracija.cpp
    studentas.cpp
)

target_compile_definitions(studentas_demo PRIVATE STUDENTAS_DEMO)

install(TARGETS studentas_demo RUNTIME DESTINATION bin)
add_executable(paveldejimo_demo
    paveldejimo_demo.cpp
    studentas.cpp
)
target_compile_definitions(paveldejimo_demo PRIVATE STUDENTAS_DEMO)

install(TARGETS paveldejimo_demo RUNTIME DESTINATION bin)

add_library(balai SHARED balai.cpp balai.h)

target_compile_definitions(balai PRIVATE BALAI_KURIAMA)

set_target_properties(balai PROPERTIES
    PREFIX ""
    OUTPUT_NAME "balai"
)

target_link_libraries(studentai PRIVATE balai)

if(MINGW)
    target_link_options(studentai PRIVATE -static)
    target_link_options(balai PRIVATE -static-libgcc -static-libstdc++)
endif()

install(TARGETS balai RUNTIME DESTINATION bin)

if(MINGW)
    enable_language(RC)

    configure_file(
        "${CMAKE_CURRENT_SOURCE_DIR}/studentai.rc.in"
        "${CMAKE_CURRENT_BINARY_DIR}/studentai.rc"
        @ONLY
    )

    target_sources(studentai PRIVATE
        "${CMAKE_CURRENT_BINARY_DIR}/studentai.rc"
    )
endif()