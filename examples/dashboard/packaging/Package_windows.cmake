# The setup, made with Inno Setup 6 (https://jrsoftware.org/isinfo.php) and CMake 3.27 or newer. It
# installs for one user, without an administrator.

configure_file(${example_package}/example.rc.in example.rc @ONLY)
target_sources(mirante_dashboard_example PRIVATE ${CMAKE_CURRENT_BINARY_DIR}/example.rc)

install(TARGETS mirante_dashboard_example RUNTIME DESTINATION bin)
install(FILES ${example_licenses} DESTINATION licenses)
# The compiler's runtime comes from InstallRequiredSystemLibraries. Qt Widgets needs no compiler of
# shaders and no OpenGL in software.
qt_generate_deploy_app_script(TARGET mirante_dashboard_example OUTPUT_SCRIPT example_deploy
    NO_TRANSLATIONS
    DEPLOY_TOOL_OPTIONS --no-compiler-runtime --no-system-d3d-compiler --no-system-dxc-compiler
        --no-opengl-sw)
install(SCRIPT ${example_deploy})
# For computers without the Visual C++ Redistributable.
set(CMAKE_INSTALL_SYSTEM_RUNTIME_DESTINATION bin)
include(InstallRequiredSystemLibraries)

set(CPACK_GENERATOR INNOSETUP)
set(CPACK_PACKAGE_FILE_NAME mirante-dashboard-example-${PROJECT_VERSION}-windows-x64)
set(CPACK_PACKAGE_INSTALL_DIRECTORY ${example_name})
# How a new version finds the old one: never change it.
set(CPACK_PACKAGE_INSTALL_REGISTRY_KEY mirante-dashboard-example)
set(CPACK_PACKAGE_EXECUTABLES mirante_dashboard_example ${example_name})
set(CPACK_INNOSETUP_RUN_EXECUTABLES mirante_dashboard_example)
set(CPACK_INNOSETUP_PROGRAM_MENU_FOLDER .)
set(CPACK_INNOSETUP_IGNORE_LICENSE_PAGE ON)
set(CPACK_INNOSETUP_USE_MODERN_WIZARD ON)
set(CPACK_INNOSETUP_ICON_FILE ${example_package}/example.ico)
set(CPACK_INNOSETUP_SETUP_PrivilegesRequired lowest)
set(CPACK_INNOSETUP_SETUP_AppPublisherURL ${PROJECT_HOMEPAGE_URL})
set(CPACK_INNOSETUP_SETUP_UninstallDisplayIcon "{app}\\bin\\mirante_dashboard_example.exe")
# Its installer does not put it on the PATH.
set(program_files "ProgramFiles(x86)")
find_program(MIRANTE_ISCC ISCC HINTS "$ENV{${program_files}}/Inno Setup 6"
    DOC "The compiler of Inno Setup, for the setup of the example")
if(MIRANTE_ISCC)
    set(CPACK_INNOSETUP_EXECUTABLE ${MIRANTE_ISCC})
endif()
include(CPack)
