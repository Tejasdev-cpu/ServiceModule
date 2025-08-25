#ifndef SETTINGS_H
#define SETTINGS_H


#include "databasemanager.h"

class Settings: public QObject
{
   Q_OBJECT

public:
    explicit Settings();
    databaseManager *objDbMngr;

    Q_INVOKABLE QVariantMap getSystemInfo();
};

#endif // SETTINGS_H
