# The options of every target. Nothing here sets a variable of CMake for the app that fetches us.

function(mirante_compile_options target)
    # Here and not for the whole project, as the app may not use them.
    set_target_properties(${target} PROPERTIES AUTOMOC ON CXX_EXTENSIONS OFF)
    target_compile_features(${target} PUBLIC cxx_std_20)
    if(MSVC)
        target_compile_options(${target} PRIVATE /utf-8)
        target_compile_definitions(${target} PRIVATE NOMINMAX)
    endif()
    if(NOT MIRANTE_DASHBOARD_DEVELOP)
        return()
    endif()
    if(MSVC)
        target_compile_options(${target} PRIVATE /W4)
    else()
        target_compile_options(${target} PRIVATE -Wall -Wextra -Wpedantic)
    endif()
    set_target_properties(${target} PROPERTIES COMPILE_WARNING_AS_ERROR ON)
endfunction()

# mirante_add_library(<target> <alias> <sources>...)
# A static library. Headers are included from src/: "mirante/look/AppStyle.h".
function(mirante_add_library target alias)
    add_library(${target} STATIC ${ARGN})
    add_library(${alias} ALIAS ${target})
    target_include_directories(${target} PUBLIC ${PROJECT_SOURCE_DIR}/src)
    mirante_compile_options(${target})
endfunction()
