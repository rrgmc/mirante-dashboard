#include "support/TestLimits.h"

#include <csignal>
#include <thread>

// Without SIGCHLD, which the system gives to any thread that takes it: Qt's handler reads what the
// thread that starts a QProcess has just written, and the thread sanitizer calls that a race. A
// thread starts with the mask of the one that makes it.
void mirante::testing::startWatch(void (*watch)())
{
    sigset_t child;
    sigset_t before;
    sigemptyset(&child);
    sigaddset(&child, SIGCHLD);
    pthread_sigmask(SIG_BLOCK, &child, &before);
    std::thread(watch).detach();
    pthread_sigmask(SIG_SETMASK, &before, nullptr);
}
