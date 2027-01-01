cmake_minimum_required(VERSION 3.25)

project(mirante_dashboard VERSION 1.1.0 LANGUAGES CXX
    DESCRIPTION "Dashboards of panels for Qt Widgets apps"
    HOMEPAGE_URL "https://github.com/rrgmc/mirante-dashboard")

# An app fetches this folder and links Mirante::Dashboard (README.md). Then only the two libraries
# are made, with the app's Qt and options. The rest is for work on the library itself.
option(MIRANTE_DASHBOARD_DEVELOP "Strict warnings, the tests and the example" ${PROJECT_IS_TOP_LEVEL})

if(PROJECT_IS_TOP_LEVEL)
    set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/bin)
    include(cmake/MiranteQt.cmake)
endif()
# An app that has found its Qt keeps it.
if(NOT TARGET Qt6::Widgets)
    find_package(Qt6 6.10 REQUIRED COMPONENTS Widgets)
endif()
if(Qt6Widgets_VERSION AND Qt6Widgets_VERSION VERSION_LESS 6.10)
    message(FATAL_ERROR "mirante-dashboard needs Qt 6.10 or newer, not ${Qt6Widgets_VERSION}")
endif()

include(cmake/MiranteTargets.cmake)
add_subdirectory(src/mirante/look)
add_subdirectory(src/mirante/dashboard)

if(MIRANTE_DASHBOARD_DEVELOP)
    enable_testing()
    include(cmake/MiranteTests.cmake)
    add_subdirectory(examples/dashboard)
    add_subdirectory(tests)
endif()
