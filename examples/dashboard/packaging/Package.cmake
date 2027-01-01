# The example as a package, with Qt in it: `cpack -C Release` in the build folder makes the setup on
# Windows and the disk image on macOS. Linux has none.

set(example_package ${CMAKE_CURRENT_LIST_DIR})
set(example_name "Mirante Dashboard Example")

set(CPACK_PACKAGE_NAME ${example_name})
set(CPACK_PACKAGE_VENDOR "Rangel Reale")
set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "The example app of the library mirante-dashboard")
set(CPACK_PACKAGE_VERSION ${PROJECT_VERSION})
set(CPACK_VERBATIM_VARIABLES ON)

set(example_licenses
    ${PROJECT_SOURCE_DIR}/LICENSE
    ${PROJECT_SOURCE_DIR}/licenses/mirante-core.txt
    ${PROJECT_SOURCE_DIR}/licenses/mirante-pages.txt
    ${example_package}/licenses/qt.txt
    ${example_package}/licenses/lgpl-3.0.txt
    ${example_package}/licenses/gpl-3.0.txt)

if(WIN32)
    include(${example_package}/Package_windows.cmake)
elseif(APPLE)
    include(${example_package}/Package_mac.cmake)
endif()
