#ifndef PACKETSAVER_H
#define PACKETSAVER_H
#include <QDebug>
#include <QXlsx/header/xlsxdocument.h>



class PacketSaver : public QObject
{
    Q_OBJECT
public:
    explicit PacketSaver(QObject *parent = nullptr);
    QString saveAsPath;
    QString saveAsPath_p2;
    QXlsx::Document* xlsx;
    QXlsx::Document* xlsx_p2;

public slots:
    void save();

signals:
    void finished();
};

#endif // PACKETSAVER_H



