# Finds Qt when this repository is built by itself: below the QT_ROOT environment variable, for a Qt
# folder that several projects share, or else in .qt/. scripts/setup.* put it there. The presets name
# the folder below that root in aqtinstall's layout, such as 6.10.3/macos.

set(MIRANTE_QT_SUBDIR "" CACHE STRING "Qt's folder below QT_ROOT or .qt (set by the presets)")
if(NOT MIRANTE_QT_SUBDIR)
    message(FATAL_ERROR "MIRANTE_QT_SUBDIR is not set. Configure with a preset: cmake --list-presets")
endif()
if(NOT "$ENV{QT_ROOT}" STREQUAL "")
    file(TO_CMAKE_PATH "$ENV{QT_ROOT}" mirante_qt_root)
else()
    set(mirante_qt_root "${CMAKE_SOURCE_DIR}/.qt")
endif()
set(MIRANTE_QT_DIR "${mirante_qt_root}/${MIRANTE_QT_SUBDIR}")
if(NOT IS_DIRECTORY "${MIRANTE_QT_DIR}/lib/cmake/Qt6")
    message(FATAL_ERROR "No Qt at ${MIRANTE_QT_DIR}. Run scripts/setup.ps1 or scripts/setup.sh.")
endif()

# The private parts are for tests/support/VirtualTime alone.
set(QT_NO_PRIVATE_MODULE_WARNING ON)
find_package(Qt6 6.10 REQUIRED COMPONENTS Core CorePrivate Gui GuiPrivate Test Widgets
    PATHS "${MIRANTE_QT_DIR}" NO_DEFAULT_PATH)
# CMake keeps the Qt it found first, whatever QT_ROOT says later.
file(REAL_PATH "${Qt6_DIR}" mirante_qt_found)
file(REAL_PATH "${MIRANTE_QT_DIR}/lib/cmake/Qt6" mirante_qt_wanted)
if(NOT mirante_qt_found STREQUAL mirante_qt_wanted)
    message(FATAL_ERROR "This build folder uses the Qt at ${Qt6_DIR}. Configure it with --fresh.")
endif()
