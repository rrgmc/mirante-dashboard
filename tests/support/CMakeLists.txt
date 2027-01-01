# What the tests share: the limits of their waits (Wait.h), and time that a test moves itself
# (VirtualTime.h), which needs private parts of Qt.
add_library(mirante_test_support STATIC
    ShownText.h
    TestClock.h
    TestLimits.cpp TestLimits.h
    VirtualTime.cpp VirtualTime.h
    VirtualTime_gui.cpp
    Wait.h)
if(WIN32)
    target_sources(mirante_test_support PRIVATE TestLimits_windows.cpp VirtualTime_windows.cpp)
else()
    target_sources(mirante_test_support PRIVATE TestLimits_posix.cpp VirtualTime_posix.cpp)
endif()
target_include_directories(mirante_test_support PUBLIC ${PROJECT_SOURCE_DIR}/tests)
target_link_libraries(mirante_test_support PUBLIC Qt6::Core Qt6::Test
    PRIVATE Qt6::CorePrivate Qt6::Gui Qt6::GuiPrivate)
mirante_compile_options(mirante_test_support)
