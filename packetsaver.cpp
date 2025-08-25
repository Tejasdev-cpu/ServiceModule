#include "packetsaver.h"
PacketSaver::PacketSaver(QObject *parent)
    : QObject{parent}
{}

void PacketSaver::save()
{
    if (xlsx && xlsx_p2 && xlsx->saveAs(saveAsPath) && xlsx_p2->saveAs(saveAsPath_p2))
    {
        qDebug() << "Packets are saved !!!";

    }
    else
    {
        qDebug() << "Failed to save Packets";
    }
      emit finished();

}
