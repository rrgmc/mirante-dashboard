foreach(test tst_plaintext tst_tablist tst_tabwheel)
    mirante_add_test(${test} SOURCES ${test}.cpp LIBRARIES Mirante::Look)
endforeach()
