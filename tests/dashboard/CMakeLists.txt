foreach(test tst_headerpill tst_layoutedits tst_layoutjson tst_layoutview tst_normalize tst_presets)
    mirante_add_test(${test} SOURCES ${test}.cpp LIBRARIES Mirante::Dashboard)
endforeach()

foreach(test tst_dashboardpage tst_dashboardstore tst_dropoverlay tst_layouteditor tst_panelregistry)
    mirante_add_test(${test} SOURCES ${test}.cpp FakePanels.h LIBRARIES Mirante::Dashboard)
endforeach()

# The style of the apps, with the tabs of the dashboards.
mirante_add_test(tst_appstyle SOURCES tst_appstyle.cpp LIBRARIES Mirante::Dashboard)

# The app in examples/dashboard, which uses the library as another app would.
mirante_add_test(tst_dashboardexample
    SOURCES tst_dashboardexample.cpp
    LIBRARIES mirante_dashboard_example_parts)
