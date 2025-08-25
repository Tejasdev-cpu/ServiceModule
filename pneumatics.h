#ifndef PNEUMATICS_H
#define PNEUMATICS_H

#include <QObject>
#include <QtQml>


#include "databasemanager.h"

class Pneumatics : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    enum subDevice{SV1,SV2,SV3,PR1};

public:


    databaseManager* objDb ;

    Pneumatics();
    ~Pneumatics();

    void checkSv1HealthStatus();
    void checkSv2HealthStatus();
    void checkSv3HealthStatus();
    void checkPr1HealthStatus();
    void checkPr2HealthStatus();
    void checkPr3HealthStatus();

signals:

     void sv1testStatus(int status , QString err);
     void sv2testStatus(int status , QString err);
     void sv3testStatus(int status , QString err);
     void healthStatusInfo (QString deviceId, int status , QString err);

public slots:

    Q_INVOKABLE void get_pneumatics_health();
    Q_INVOKABLE void checkHealth(QString nModuleId);
};

#endif // PNEUMATICS_H
