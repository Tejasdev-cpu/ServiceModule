#ifndef DATABASEMANAGER_H
#define DATABASEMANAGER_H

#include <QObject>
#include <QSql>
#include <QSqlDatabase>
#include <QVariant>
#include <QVariantMap>
#include <QMap>

#include "loginfo.h"
#include "from_firmware_temp.h"
#include "healthinfo.h"
#include "QtSerialPort/QSerialPort"
#include "QtSerialPort/QSerialPortInfo"
#include <iostream>
#include <vector>
#include "bomreport.h"

class QQmlEngine;
class QJSEngine;

class databaseManager :  public QObject
{
    Q_OBJECT

public:
    static databaseManager *instance();
    int    m_nHealthcheckCount = 0;
    int    m_nDataCount;

    static QObject *qmlInstance(QQmlEngine *engine, QJSEngine *scriptEngine);
    void   openDatabase();

    void   getSystemLogData(QList<logInfo>* lstSystemData);
    QMap   <QString, QString>  getSystemDetails();
    void   getHourSystemLogData(QList<logInfo>* lstSystemData);
    healthInfo getHealthStatus (QString subId);
    void   LiveDiagnosis(QList<logInfo>* lstSystemData);
    int    GetColumnIndex( QString szTable , QString szColumn );
    void   getEventLogdata(QList<logInfo>* lstSystemData);
    void   getSelfLogData(QList<logInfo>* lstSystemData);
   // Q_INVOKABLE  bool updateRow(int id, const QString &productName, const QString &quantity, const QString &cost, const QString &total);


   Q_INVOKABLE QVariantList loadAllRows();
   Q_INVOKABLE bool clearAllRows();

   Q_INVOKABLE bool insertRow( const QString id,const QString prod_name,const QString &part_no,const QString &part_description,const QString &active_or_obsolete,const QString &manufacturer, QDate mfg_date,QDate expiry_date,const QString warranty,const QString &unit_cost, const QString &quantity, const QString &total);

   Q_INVOKABLE  bool deleteRowById(int id);
   Q_INVOKABLE void getProductData(QList<logInfo>* lstProductData);


signals:
    void   NotifyHealthCheckData(QList<from_firmware_temp> lstFirmwareData, int startPoint);

public slots:
    void   setFirmwareStatus(bool bStatus);

private:

    QSqlDatabase  m_database ;
    databaseManager();
    static databaseManager* m_pThis;
    QMap <QString, QString> m_lstSystemdetails;
    QList<from_firmware_temp> m_lstFirmwareData;
    bool m_bHealthStatus = false;
};

#endif // DATABASEMANAGER_H
