#pragma once

#include "mirante/dashboard/DashboardDisplay.h"
#include "mirante/dashboard/DashboardPage.h"
#include "mirante/dashboard/DashboardRules.h"
#include "mirante/dashboard/DashboardStore.h"
#include "mirante/dashboard/LayoutEditor.h"
#include "mirante/dashboard/layout/LockState.h"
#include "mirante/dashboard/panels/PanelRegistry.h"

namespace example
{

// What only this app knows of the settings in its dashboards.
class ExampleRules : public mirante::DashboardRules
{
public:
    // Nothing: this is the first version, so no file has an older form. A later version that
    // renames a setting converts the old name here, for every file that is read.
    void convert(mirante::Dashboard &dashboard) const override;
    // Nothing: a note and a list hold no ID of another panel. A panel that follows another one
    // keeps that ID in its settings, and in a copy of the dashboard it has to follow the copy.
    void changeIds(mirante::Panel &panel, const QHash<QString, QString> &given) const override;
};

// The panel types of this app: a note and a list.
void addPanelTypes(mirante::PanelRegistry &registry);

// Makes the folder of the dashboards. The library leaves this to the app, which decides who else
// can read it. This one lets the system decide. On failure gives false and says why in `error`.
bool makeFolder(const QString &folder, QString *error);

// All that the windows of the app share: one set for the whole program, which outlives them.
class ExampleDashboards
{
public:
    // Reads the dashboards in the folder.
    explicit ExampleDashboards(const QString &folder);

    mirante::DashboardServices services();

private:
    // In this order: each may use those above it.
    ExampleRules m_rules;
    mirante::PanelRegistry m_registry;
    mirante::DashboardStore m_store; // writes what is left when it goes
    mirante::LayoutEditor m_editor;
    mirante::LockState m_locks;
    // The filter around all panels, and whether they show title bars. This app changes neither.
    mirante::DashboardDisplay m_display;
};

} // namespace example
