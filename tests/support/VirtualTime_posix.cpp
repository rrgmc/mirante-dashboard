#include "support/VirtualTime.h"

#include <private/qeventdispatcher_unix_p.h>

namespace mirante::testing
{

std::unique_ptr<QAbstractEventDispatcher> systemDispatcher()
{
    return std::make_unique<QEventDispatcherUNIX>();
}

} // namespace mirante::testing
