#include "mirante/dashboard/panels/PanelDialog.h"

#include "mirante/dashboard/panels/PanelLookForm.h"

#include <QDialogButtonBox>
#include <QVBoxLayout>

namespace mirante
{

PanelDialog::PanelDialog(const PanelLook &look, QWidget *parent) : QDialog(parent)
{
    setObjectName(QStringLiteral("panelDialog"));
    setWindowTitle(tr("Edit panel"));
    m_form = new PanelLookForm(look, this);
    auto *buttons = new QDialogButtonBox(QDialogButtonBox::Ok | QDialogButtonBox::Cancel, this);
    auto *layout = new QVBoxLayout(this);
    layout->addWidget(m_form);
    layout->addWidget(buttons);

    connect(buttons, &QDialogButtonBox::accepted, this, &QDialog::accept);
    connect(buttons, &QDialogButtonBox::rejected, this, &QDialog::reject);
}

PanelLook PanelDialog::look() const
{
    return m_form->look();
}

} // namespace mirante
