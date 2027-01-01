# mirante_add_test(<test> SOURCES <sources>... LIBRARIES <libraries>...)
# A Qt Test program, run by ctest. It finds Qt, shows no window, and has a home folder of its own.

set(MIRANTE_TEST_LIMIT 120) # seconds for one test, which ends its waits before (TestLimits.h)

function(mirante_add_test test)
    cmake_parse_arguments(PARSE_ARGV 1 arg "" "" "SOURCES;LIBRARIES")
    add_executable(${test} ${arg_SOURCES})
    target_link_libraries(${test} PRIVATE ${arg_LIBRARIES} mirante_test_support Qt6::Test)
    mirante_compile_options(${test})
    add_test(NAME ${test} COMMAND ${test} -o -,tap) # the plain logger prints nothing to a pipe on Windows
    set(home ${CMAKE_BINARY_DIR}/test-home/${test})
    file(MAKE_DIRECTORY ${home})
    set_tests_properties(${test} PROPERTIES
        TIMEOUT ${MIRANTE_TEST_LIMIT}
        ENVIRONMENT "QT_QPA_PLATFORM=offscreen;QT_PLUGIN_PATH=${MIRANTE_QT_DIR}/plugins;HOME=${home};USERPROFILE=${home};MIRANTE_TEST_LIMIT=${MIRANTE_TEST_LIMIT}")
    if(WIN32)
        set_property(TEST ${test} APPEND PROPERTY
            ENVIRONMENT_MODIFICATION "PATH=path_list_prepend:${MIRANTE_QT_DIR}/bin")
        # Offscreen, Qt finds no font of Windows by itself. Each letter is then a wide box, and no
        # text has the room that it has for a user. Not the whole folder, which takes long to read.
        set(fonts ${CMAKE_BINARY_DIR}/test-fonts)
        file(TO_CMAKE_PATH "$ENV{SystemRoot}/Fonts" system_fonts)
        foreach(font segoeui segoeuib segoeuii consola)
            if(EXISTS ${system_fonts}/${font}.ttf AND NOT EXISTS ${fonts}/${font}.ttf)
                file(COPY ${system_fonts}/${font}.ttf DESTINATION ${fonts})
            endif()
        endforeach()
        set_property(TEST ${test} APPEND PROPERTY ENVIRONMENT "QT_QPA_FONTDIR=${fonts}")
    endif()
endfunction()
