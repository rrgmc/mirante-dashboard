# The app as a bundle, and the disk image to drag it from.

target_sources(mirante_dashboard_example PRIVATE ${example_package}/example.icns)
set_source_files_properties(${example_package}/example.icns PROPERTIES
    MACOSX_PACKAGE_LOCATION Resources)
set_target_properties(mirante_dashboard_example PROPERTIES
    MACOSX_BUNDLE ON
    INSTALL_RPATH @executable_path/../Frameworks # where the bundle has its Qt
    OUTPUT_NAME ${example_name}
    MACOSX_BUNDLE_BUNDLE_NAME ${example_name}
    MACOSX_BUNDLE_GUI_IDENTIFIER com.rangelreale.mirante-dashboard-example
    MACOSX_BUNDLE_ICON_FILE example.icns
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION})

install(TARGETS mirante_dashboard_example BUNDLE DESTINATION .)
install(FILES ${example_licenses} DESTINATION "${example_name}.app/Contents/Resources/licenses")
qt_generate_deploy_app_script(TARGET mirante_dashboard_example OUTPUT_SCRIPT example_deploy
    NO_TRANSLATIONS)
install(SCRIPT ${example_deploy})
# Qt in the bundle breaks its signature, and macOS on Apple silicon starts no unsigned code. This one
# names no developer, so a downloaded copy needs Open Anyway in System Settings.
install(CODE "
    set(app \"\$ENV{DESTDIR}\${CMAKE_INSTALL_PREFIX}/${example_name}.app\")
    execute_process(COMMAND codesign --force --deep --sign - \"\${app}\"
        COMMAND_ERROR_IS_FATAL ANY)
    execute_process(COMMAND codesign --verify --strict --deep \"\${app}\"
        COMMAND_ERROR_IS_FATAL ANY)
")

set(CPACK_GENERATOR DragNDrop)
set(CPACK_PACKAGE_FILE_NAME mirante-dashboard-example-${PROJECT_VERSION}-macos)
set(CPACK_DMG_VOLUME_NAME ${example_name})
include(CPack)
