#include "mirante/dashboard/panels/MessagePanel.h"

#include "mirante/look/MessageView.h"

#include <QVBoxLayout>

namespace mirante
{

MessagePanel::MessagePanel(const QIcon &icon, const QString &title, const QString &text,
                           QWidget *parent)
    : PanelWidget(parent)
{
    auto *layout = new QVBoxLayout(this);
    layout->setContentsMargins(0, 0, 0, 0);
    layout->addWidget(new MessageView(icon, title, text, this));
}

} // namespace mirante
