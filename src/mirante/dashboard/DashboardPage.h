#pragma once

#include "mirante/dashboard/layout/LayoutTree.h"

#include <QColor>
#include <QPointer>
#include <QString>
#include <QWidget>

#include <memory>

namespace mirante
{

class CellFrame;
class DashboardDisplay;
class DashboardStore;
class LayoutEditor;
class LayoutView;
class LockState;
class PanelCellFactory;
class PanelRegistry;

// What every window that shows a dashboard works with. One set for the whole program.
struct DashboardServices {
    DashboardStore &store;
    const PanelRegistry &registry;
    LayoutEditor &editor;
    LockState &locks;
    DashboardDisplay &display;
};

// One dashboard, shown. It follows the store and the lock, and moves whole between the main window
// and a window of its own, so its panels are never made twice.
class DashboardPage : public QWidget
{
    Q_OBJECT

public:
    DashboardPage(const DashboardServices &services, const QString &dashboard,
                  QWidget *parent = nullptr);
    ~DashboardPage() override;

    QString dashboard() const { return m_dashboard; }
    LayoutView *view() const { return m_view; }

    // Adds a panel where the user expects it: in the focused cell if that is empty, or in the first
    // empty one, or else beside the largest one.
    void addPanel(const QString &type);

    // Whether a panel has a row for the item, also one in a tab that is not in front.
    bool hasItem(const QString &item) const { return cellWith(item); }
    // Brings that panel to the front, one in sight before the others, and goes to the row.
    void showItem(const QString &item);

    // Shows a cell over the whole dashboard, or puts it back. With null, the focused cell, or the
    // only one.
    void toggleMaximized(QWidget *cell = nullptr);
    bool isCellMaximized(const QWidget *cell = nullptr) const;
    bool canMaximize() const;

    // For the keys of the app, which chooses them. Neither does anything while a cell is maximized.
    // They give the focus to the cell, as a click on its header does, and Tab goes on into it.
    //
    // Moves the focus to the next cell on that side, and to the first cell when none in sight has
    // it. At the edge of the dashboard it stays.
    void moveFocus(Edge side);
    // Opens another tab of the tab group that the focused cell is in, 1 for the next and -1 for the
    // one before, and goes round at the ends. Of groups in each other it is the innermost one.
    void switchTab(int step);

    // Of the gaps between the panels and around them. None is that of the system. Again after a
    // change of the app's palette.
    void setFrameColor(const QColor &color);

signals:
    void maximizedChanged();

protected:
    void paintEvent(QPaintEvent *event) override;

private:
    void focusMovedTo(QWidget *widget);
    void showFocus();
    void restore();
    void focusCell(QWidget *cell);
    QWidget *cellToMaximize() const;
    CellFrame *cellWith(const QString &item) const;

    DashboardServices m_services;
    QString m_dashboard;
    std::unique_ptr<PanelCellFactory> m_factory;
    LayoutView *m_view = nullptr;
    QPointer<QWidget> m_focused;
    QPointer<QWidget> m_maximized;
    QColor m_frameColor;
};

} // namespace mirante
