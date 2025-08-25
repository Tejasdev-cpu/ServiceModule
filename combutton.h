#ifndef COMBUTTON_H
#define COMBUTTON_H

#include <QObject>
#include <QtQml>

class ComButton : public QObject
{
    Q_OBJECT
    QML_ELEMENT
public:
    ComButton();

public slots:
    void onClickedButton(QString str);

};

#endif // COMBUTTON_H
