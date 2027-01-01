#include "ExampleIcons.h"

#include "mirante/look/LineIcons.h"

#include <QPainter>

namespace example
{

namespace
{

using Draw = void (*)(QPainter *painter);

class ExampleIcon : public mirante::icons::LineIconEngine
{
public:
    explicit ExampleIcon(Draw draw) : m_draw(draw) {}

    QIconEngine *clone() const override { return new ExampleIcon(*this); }

protected:
    void paintIn(QPainter &painter, const QRect &rect, const QColor &color,
                 const QColor & /*background*/) override
    {
        mirante::icons::paintLines(painter, rect, color, m_draw);
    }

private:
    Draw m_draw;
};

// Both on the grid of 16 by 16 that paintLines() sets up.

void drawNote(QPainter *painter)
{
    painter->drawRect(QRectF(3, 2.5, 10, 11));
    for (const qreal y : {5.5, 8.0, 10.5})
        painter->drawLine(QPointF(5.5, y), QPointF(10.5, y));
}

void drawList(QPainter *painter)
{
    for (const qreal y : {4.0, 8.0, 12.0}) {
        mirante::icons::dot(painter, QPointF(3.5, y), 1);
        painter->drawLine(QPointF(6.5, y), QPointF(13.5, y));
    }
}

} // namespace

QIcon noteIcon()
{
    return QIcon(new ExampleIcon(drawNote));
}

QIcon listIcon()
{
    return QIcon(new ExampleIcon(drawList));
}

} // namespace example
