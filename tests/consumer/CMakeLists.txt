# An app of its own that fetches the library, as README.md says, and shows a dashboard. It sets
# nothing else, neither AUTOMOC nor the version of C++, so what the library forgets is seen here.
#
# Here it is also added to the library's tests, which configure, build and run it in a build folder of
# its own.
if(PROJECT_NAME STREQUAL "mirante_dashboard")
    add_test(NAME consumer COMMAND ${CMAKE_CTEST_COMMAND}
        --build-and-test ${CMAKE_CURRENT_SOURCE_DIR} ${CMAKE_BINARY_DIR}/consumer
        --build-generator ${CMAKE_GENERATOR}
        --build-noclean # a second run compiles only what changed
        --build-config $<CONFIG>
        --build-options
            -DFETCHCONTENT_SOURCE_DIR_MIRANTE_DASHBOARD=${PROJECT_SOURCE_DIR}
            -DCMAKE_PREFIX_PATH=${MIRANTE_QT_DIR}
            -DCMAKE_OSX_DEPLOYMENT_TARGET=${CMAKE_OSX_DEPLOYMENT_TARGET}
        --test-command ${CMAKE_CTEST_COMMAND} -C $<CONFIG> --output-on-failure)
    set_tests_properties(consumer PROPERTIES
        TIMEOUT 900 # it compiles the library again
        ENVIRONMENT "QT_QPA_PLATFORM=offscreen;QT_PLUGIN_PATH=${MIRANTE_QT_DIR}/plugins")
    if(WIN32)
        set_property(TEST consumer APPEND PROPERTY
            ENVIRONMENT_MODIFICATION "PATH=path_list_prepend:${MIRANTE_QT_DIR}/bin")
    endif()
    return()
endif()

cmake_minimum_required(VERSION 3.25)
project(mirante_dashboard_consumer LANGUAGES CXX)

find_package(Qt6 6.10 REQUIRED COMPONENTS Widgets)

include(FetchContent)
# The address does not matter: the test gives the folder of the library in its place.
FetchContent_Declare(mirante_dashboard
    URL https://github.com/rrgmc/mirante-dashboard/archive/refs/tags/v0.1.0.tar.gz
    SYSTEM)
FetchContent_MakeAvailable(mirante_dashboard)

foreach(target mirante_dashboard_example tst_dashboardpage)
    if(TARGET ${target})
        message(FATAL_ERROR "An app that fetches the library must not get ${target}")
    endif()
endforeach()
if(CMAKE_AUTOMOC OR CMAKE_CXX_STANDARD)
    message(FATAL_ERROR "The library changed the options of the app that fetches it")
endif()

add_executable(consumer main.cpp)
target_link_libraries(consumer PRIVATE Mirante::Dashboard)
enable_testing()
add_test(NAME consumer COMMAND consumer)
