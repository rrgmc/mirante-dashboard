// The least that an app needs for one dashboard, without tabs. Shows it, adds a panel, and ends
// with 0 when the panel is there.
#include "mirante/dashboard/DashboardDisplay.h"
#include "mirante/dashboard/DashboardPage.h"
#include "mirante/dashboard/DashboardRules.h"
#include "mirante/dashboard/DashboardStore.h"
#include "mirante/dashboard/LayoutEditor.h"
#include "mirante/dashboard/layout/LockState.h"
#include "mirante/dashboard/panels/PanelRegistry.h"
#include "mirante/dashboard/panels/PanelType.h"
#include "mirante/look/AppStyle.h"

#include <QApplication>
#include <QDir>
#include <QTemporaryDir>

#include <memory>

namespace
{

class EmptyPanel : public mirante::PanelWidget
{
public:
    using PanelWidget::PanelWidget;
    void setSettings(const QJsonObject &settings) override { m_settings = settings; }
    QJsonObject settings() const override { return m_settings; }

private:
    QJsonObject m_settings;
};

class EmptyPanelType : public mirante::PanelType
{
public:
    QString id() const override { return QStringLiteral("empty"); }
    QString name() const override { return QStringLiteral("Empty"); }
    QString description() const override { return QStringLiteral("Nothing"); }
    QIcon icon() const override { return {}; }
    mirante::PanelWidget *createWidget(QWidget *parent) const override
    {
        return new EmptyPanel(parent);
    }
};

class Rules : public mirante::DashboardRules
{
public:
    void convert(mirante::Dashboard &) const override {}
    void changeIds(mirante::Panel &, const QHash<QString, QString> &) const override {}
};

bool makeFolder(const QString &folder, QString *)
{
    return QDir().mkpath(folder);
}

} // namespace

int main(int argc, char *argv[])
{
    const QApplication application(argc, argv);
    QApplication::setStyle(new mirante::AppStyle);
    const QTemporaryDir folder;

    const Rules rules;
    mirante::PanelRegistry registry;
    registry.add(std::make_unique<EmptyPanelType>());
    mirante::DashboardStore store(folder.path(), rules, makeFolder);
    store.load();
    mirante::LayoutEditor editor(store, registry, QStringLiteral("Show Count"));
    mirante::LockState locks;
    mirante::DashboardDisplay display;

    const QString id = store.add({});
    mirante::DashboardPage page({store, registry, editor, locks, display}, id);
    page.show();
    page.addPanel(QStringLiteral("empty"));
    QApplication::processEvents();
    return page.findChild<mirante::PanelWidget *>() ? 0 : 1;
}
