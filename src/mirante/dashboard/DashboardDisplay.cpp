#include "mirante/dashboard/DashboardDisplay.h"

namespace mirante
{

void DashboardDisplay::setQuickFilter(const QJsonObject &filter)
{
    if (filter == m_quickFilter)
        return;
    m_quickFilter = filter;
    emit quickFilterChanged();
}

void DashboardDisplay::setHidesTitleBars(bool hides)
{
    if (hides == m_hidesTitleBars)
        return;
    m_hidesTitleBars = hides;
    emit hidesTitleBarsChanged();
}

void DashboardDisplay::setShowsHiddenTitleBars(bool shows)
{
    if (shows == m_showsHiddenTitleBars)
        return;
    m_showsHiddenTitleBars = shows;
    emit showsHiddenTitleBarsChanged();
}

void DashboardDisplay::setMaximizeKey(const QKeySequence &key)
{
    if (key == m_maximizeKey)
        return;
    m_maximizeKey = key;
    emit maximizeKeyChanged();
}

} // namespace mirante
