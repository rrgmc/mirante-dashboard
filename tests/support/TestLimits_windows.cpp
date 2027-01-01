#include "support/TestLimits.h"

#include <thread>

void mirante::testing::startWatch(void (*watch)())
{
    std::thread(watch).detach();
}
