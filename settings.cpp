#include <QDebug>

#include "settings.h"

Settings::Settings()
{

}

QVariantMap Settings::getSystemInfo()
{
    QVariantMap systemInfo;
    QMap <QString,QString>lstSystemdetails;

    objDbMngr = databaseManager::instance();
    lstSystemdetails = objDbMngr->getSystemDetails();
    foreach (QString key, lstSystemdetails.keys())
    {
        systemInfo[key] = QVariant::fromValue(lstSystemdetails[key]);
    }
    qDebug() << systemInfo;

    return systemInfo;
}
