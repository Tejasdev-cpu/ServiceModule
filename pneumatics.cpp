#include <QDebug>
#include <QtConcurrent>
#include <QQuickView>


#include "pneumatics.h"
#include "databasemanager.h"
#include "healthinfo.h"

Pneumatics::Pneumatics()
{
    qDebug() << "Pneumatics::Pneumatics()";
    objDb = databaseManager::instance();
}

Pneumatics::~Pneumatics()
{

}

void Pneumatics::checkSv1HealthStatus()
{
    qDebug() << "Pneumatics::checkSv1HealthStatus()";
    healthInfo objHealthInfo = objDb->getHealthStatus("SV1");
    qDebug() << "Pneumatics::checkSv1HealthStatus()" << objHealthInfo.m_errorInfo;
    emit healthStatusInfo("SV1",objHealthInfo.m_healthStatus,objHealthInfo.m_errorInfo );

}

void Pneumatics::checkSv2HealthStatus()
{
    qDebug() << "Pneumatics::checkSv2HealthStatus()";

    healthInfo objHealthInfo = objDb->getHealthStatus("SV2");
    qDebug() << "Pneumatics::checkSv2HealthStatus()" << objHealthInfo.m_errorInfo;
    emit healthStatusInfo("SV2",objHealthInfo.m_healthStatus,objHealthInfo.m_errorInfo );

}

void Pneumatics::checkSv3HealthStatus()
{
     qDebug() << "Pneumatics::checkSv3HealthStatus()";

     healthInfo objHealthInfo =  objDb->getHealthStatus("SV3");
     qDebug() << "Pneumatics::checkSv3HealthStatus()" << objHealthInfo.m_errorInfo;
     emit healthStatusInfo("SV3",objHealthInfo.m_healthStatus,objHealthInfo.m_errorInfo );
}

void Pneumatics::checkPr1HealthStatus()
{
     qDebug() << "Pneumatics::checkPr1HealthStatus()";

     healthInfo objHealthInfo =  objDb->getHealthStatus("PR1");
     qDebug() << "Pneumatics::checkPr1HealthStatus()" << objHealthInfo.m_errorInfo;
     emit healthStatusInfo("PR1",objHealthInfo.m_healthStatus,objHealthInfo.m_errorInfo );
}

void Pneumatics::checkPr2HealthStatus()
{
     qDebug() << "Pneumatics::checkPr2HealthStatus()";

     healthInfo objHealthInfo =  objDb->getHealthStatus("PR2");
     qDebug() << "Pneumatics::checkPr1HealthStatus()" << objHealthInfo.m_errorInfo;
     emit healthStatusInfo("PR2",objHealthInfo.m_healthStatus,objHealthInfo.m_errorInfo );

}

void Pneumatics::checkPr3HealthStatus()
{
     qDebug() << "Pneumatics::checkPr3HealthStatus()";

     healthInfo objHealthInfo =  objDb->getHealthStatus("PR3");
     qDebug() << "Pneumatics::checkPr1HealthStatus()" << objHealthInfo.m_errorInfo;
     emit healthStatusInfo("PR3",objHealthInfo.m_healthStatus,objHealthInfo.m_errorInfo );
}

void Pneumatics::get_pneumatics_health()
{
    checkSv1HealthStatus();
    checkSv2HealthStatus();
    checkSv3HealthStatus();
    checkPr1HealthStatus();
    checkPr2HealthStatus();
    checkPr3HealthStatus();
}

void Pneumatics::checkHealth(QString nModuleId)
{
    qDebug() << "Pneumatics::checkPr1HealthStatus()" <<nModuleId ;
    if("SV1" == nModuleId)
    {
        checkSv1HealthStatus();
    }
    else if("SV2" == nModuleId)
    {
        checkSv2HealthStatus();
    }
    else if("SV3" == nModuleId)
    {
        checkSv3HealthStatus();
    }
    else if("PR1" == nModuleId)
    {
        checkPr1HealthStatus();
    }
    else if("PR2" == nModuleId)
    {
        checkPr2HealthStatus();
    }
    else if("PR3" == nModuleId)
    {
        checkPr3HealthStatus();
    }
}
