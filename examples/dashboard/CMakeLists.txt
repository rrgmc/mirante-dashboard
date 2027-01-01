# A small app over the library, to learn from.

# All but the main, so that its test (tests/dashboard/tst_dashboardexample.cpp) can use it too.
add_library(mirante_dashboard_example_parts STATIC
    ExampleDashboards.cpp ExampleDashboards.h
    ExampleIcons.cpp ExampleIcons.h
    ExampleWindow.cpp ExampleWindow.h
    ListPanel.cpp ListPanel.h
    NotePanel.cpp NotePanel.h)
target_include_directories(mirante_dashboard_example_parts PUBLIC ${CMAKE_CURRENT_SOURCE_DIR})
target_link_libraries(mirante_dashboard_example_parts PUBLIC Mirante::Dashboard)
mirante_compile_options(mirante_dashboard_example_parts)

add_executable(mirante_dashboard_example main.cpp)
target_link_libraries(mirante_dashboard_example PRIVATE mirante_dashboard_example_parts)
mirante_compile_options(mirante_dashboard_example)
set_target_properties(mirante_dashboard_example PROPERTIES WIN32_EXECUTABLE ON) # no console

# Its packages, which each release has (docs/design.md).
if(PROJECT_IS_TOP_LEVEL)
    include(packaging/Package.cmake)
endif()
