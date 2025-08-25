#include  <QCoreApplication>
#include <QDir>
#include <QSqlQuery>
#include <QQmlEngine>
#include <QSettings>
#include <QDate>
#include <QDebug>
#include <QSqlError>


#include "databasemanager.h"

databaseManager* databaseManager::m_pThis = 0;

databaseManager::databaseManager()
{
    openDatabase();
}

void databaseManager::openDatabase()
{

    QSettings settings("C:\\Config.ini", QSettings::IniFormat);
    settings.beginGroup("Database");
    QString connectionString = settings.value("ConnectionString", "").toString();
    settings.endGroup();

    qDebug() << "Raw connection string:" << connectionString;
    qDebug() << "Available drivers:" << QSqlDatabase::drivers();


    QStringList parts = connectionString.split(QRegExp("\\s+"), Qt::SkipEmptyParts);
    QMap<QString, QString> params;
    for (const QString &part : parts) {
        QStringList keyValue = part.split('=');
        if (keyValue.size() == 2)
            params[keyValue[0]] = keyValue[1];
    }

    QString host = params.value("Host", "");
    int port = params.contains("Port") ? params["Port"].toInt() : 5432;
    QString dbName = params.value("DatabaseName", "");
    QString user = params.value("Username", "");
    QString password = params.value("Password", "");

    qDebug() << "Host:" << host;
    qDebug() << "Port:" << port;
    qDebug() << "DatabaseName:" << dbName;
    qDebug() << "Username:" << user;
    qDebug() << "Password:" << password;

    m_database = QSqlDatabase::addDatabase("QPSQL", "my_connection");
    m_database.setHostName(host);
    m_database.setPort(port);
    m_database.setDatabaseName(dbName);
    m_database.setUserName(user);
    m_database.setPassword(password);

    if (!m_database.open()) {
        qWarning() << "Failed to open database!";
        qWarning() << "Error:" << m_database.lastError().text();
        return;
    }
    qDebug() << "Database opened successfully!";

}

void  databaseManager::getSystemLogData(QList<logInfo>* lstSystemData)
{
    if (!lstSystemData) {
        qWarning() << "getSystemLogData called with null pointer!";
        return;
    }
    int nCount = 0;
    if (!m_database.isOpen() && !m_database.open()) {
        qWarning() << "Database not open! Error:" << m_database.lastError().text();
        return;
    }
    QSqlQuery query("SELECT * FROM spselect_selftestreports()", m_database);

    while( query.next() )
    {
        logInfo alarmLogInfo;
        alarmLogInfo.setId(query.value(0).toString());
        alarmLogInfo.setDate(query.value(1).toString());
        alarmLogInfo.setTime(query.value(2).toString());

        QString ie = query.value(3).toString();
        alarmLogInfo.setIE(ie);

        alarmLogInfo.setRes(query.value(4).toString());
        alarmLogInfo.setLeakage(query.value(5).toString());
        alarmLogInfo.setFlow_sensor(query.value(6).toString());
        alarmLogInfo.setFiveGas_analyser(query.value(7).toString());

        double battery1 = query.value(8).toString().toDouble();
        alarmLogInfo.setBattery_1(QString::number(battery1));

        double battery2 = query.value(9).toString().toDouble();
        alarmLogInfo.setBattery_2(QString::number(battery2));

        double mainTemp = query.value(10).toString().toDouble();
        alarmLogInfo.setMain_Controller_Board_Temperature(QString::number(mainTemp));

        double gasTemp = query.value(11).toString().toDouble();
        alarmLogInfo.setGas_Analyzer_Board_Temperature(QString::number(gasTemp));

        double batteryTemp = query.value(12).toString().toDouble();
        alarmLogInfo.setBattery_Board_Temperature(QString::number(batteryTemp));

        double ps01 = query.value(13).toString().toDouble();
        alarmLogInfo.setPS01(QString::number(ps01));

        double ps02 = query.value(14).toString().toDouble();
        alarmLogInfo.setPS02(QString::number(ps02));

        double ps03 = query.value(15).toString().toDouble();
        alarmLogInfo.setPS03(QString::number(ps03));

        double ps04 = query.value(16).toString().toDouble();
        alarmLogInfo.setPS04(QString::number(ps04));

        double ps05 = query.value(17).toString().toDouble();
        alarmLogInfo.setPS05(QString::number(ps05));

        double ps06 = query.value(18).toString().toDouble();
        alarmLogInfo.setPS06(QString::number(ps06));

        double ps07 = query.value(19).toString().toDouble();
        alarmLogInfo.setPS07(QString::number(ps07));

        double ps08 = query.value(20).toString().toDouble();
        alarmLogInfo.setPS08(QString::number(ps08));

        double ps09 = query.value(21).toString().toDouble();
        alarmLogInfo.setPS09(QString::number(ps09));

        double ps10 = query.value(22).toString().toDouble();
        alarmLogInfo.setPS10(QString::number(ps10));

        double ps11 = query.value(23).toString().toDouble();
        alarmLogInfo.setPS11(QString::number(ps11));

        double ps12 = query.value(24).toString().toDouble();
        alarmLogInfo.setPS12(QString::number(ps12));

        double ps13 = query.value(25).toString().toDouble();
        alarmLogInfo.setPS13(QString::number(ps13));

        alarmLogInfo.setResult(query.value(26).toString());


        bool failCondition = false;

        QString failReason;
        if (battery1 < 25) { failCondition = true; failReason += "battery1, "; }
        if (battery2 < 25) { failCondition = true; failReason += "battery2, "; }
        if (mainTemp > 45) { failCondition = true; failReason += "mainTemp, "; }
        if (gasTemp > 45) { failCondition = true; failReason += "gasTemp, "; }
        if (batteryTemp > 45) { failCondition = true; failReason += "batteryTemp, "; }

        if (ie != "1:2" && ie != "2:1") {
            failCondition = true;
            failReason += "IE, ";
        }
        if ((ps01 < 0) || (ps01 > 10)) { failCondition = true; failReason += "PS0, "; }
        if ((ps02 < 0) || (ps02 > 10)) { failCondition = true; failReason += "PS02, "; }
        if ((ps03 < 0) || (ps03 > 10)) { failCondition = true; failReason += "PS03, "; }
        if ((ps04 < 0) || (ps04 > 10)) { failCondition = true; failReason += "PS04, "; }

        if ((ps05 < 0) || (ps05 > 160)) { failCondition = true; failReason += "PS05, "; }
        if ((ps06 < 0) || (ps06 > 160)) { failCondition = true; failReason += "PS06, "; }
        if ((ps07 < 0) || (ps07 > 160)) { failCondition = true; failReason += "PS07, "; }
        if ((ps08 < 0) || (ps08 > 160)) { failCondition = true; failReason += "PS08, "; }


        if ((ps09 < 0) || (ps09 > 100)) { failCondition = true; failReason += "PS09, "; }
        if ((ps10 < 0) || (ps10 > 100)) { failCondition = true; failReason += "PS10, "; }
        if ((ps11 < 0) || (ps11 > 100)) { failCondition = true; failReason += "PS11, "; }
        if ((ps12 < 0) || (ps12 > 100)) { failCondition = true; failReason += "PS12, "; }
        if ((ps13 < 0) || (ps13 > 100)) { failCondition = true; failReason += "PS13, "; }
        failReason.remove(QRegExp(",\\s*$"));

        alarmLogInfo.setResult(failCondition ?"Fail ( " +failReason.trimmed()+" )" : "Success");
        lstSystemData->insert(nCount,alarmLogInfo);

        nCount++;
    }
}
bool databaseManager::deleteRowById(int id) {
    QSqlDatabase db = QSqlDatabase::database("my_connection");

    if (!db.isOpen()) {
        if (!db.open()) {
            qDebug() << "Failed to open database:" << db.lastError().text();
            return false;
        }
    }

    QSqlQuery query(db);
    query.prepare("DELETE FROM tbl_product_entry_new WHERE id = :id");
    query.bindValue(":id", id);
    if (!query.exec()) {
        qDebug() << "Failed to delete row with ID" << id << ":" << query.lastError().text();
        return false;
    }

    return true;
}


void databaseManager::getSelfLogData(QList<logInfo>* lstSystemData)
{
    if (!lstSystemData) {
        qWarning() << "getSelfLogData called with null pointer!";
        return;
    }

    int nCount = 0;

    if (!m_database.isOpen() && !m_database.open()) {
        qWarning() << "Database not open! Error:" << m_database.lastError().text();
        return;
    }

    QSqlQuery query("SELECT * FROM spselect_selftestreports() ORDER BY id DESC", m_database);

    while (query.next())
    {
        logInfo alarmLogInfo;
        alarmLogInfo.setId(query.value(0).toString());
        alarmLogInfo.setDate(query.value(1).toString());
        alarmLogInfo.setTime(query.value(2).toString());

        QString ie = query.value(3).toString();
        alarmLogInfo.setIE(ie);

        alarmLogInfo.setRes(query.value(4).toString());
        alarmLogInfo.setLeakage(query.value(5).toString());
        alarmLogInfo.setFlow_sensor(query.value(6).toString());
        alarmLogInfo.setFiveGas_analyser(query.value(7).toString());

        double battery1 = query.value(8).toString().toDouble();
        alarmLogInfo.setBattery_1(QString::number(battery1));

        double battery2 = query.value(9).toString().toDouble();
        alarmLogInfo.setBattery_2(QString::number(battery2));

        double mainTemp = query.value(10).toString().toDouble();
        alarmLogInfo.setMain_Controller_Board_Temperature(QString::number(mainTemp));

        double gasTemp = query.value(11).toString().toDouble();
        alarmLogInfo.setGas_Analyzer_Board_Temperature(QString::number(gasTemp));

        double batteryTemp = query.value(12).toString().toDouble();
        alarmLogInfo.setBattery_Board_Temperature(QString::number(batteryTemp));

        double ps01 = query.value(13).toString().toDouble();
        alarmLogInfo.setPS01(QString::number(ps01));

        double ps02 = query.value(14).toString().toDouble();
        alarmLogInfo.setPS02(QString::number(ps02));

        double ps03 = query.value(15).toString().toDouble();
        alarmLogInfo.setPS03(QString::number(ps03));

        double ps04 = query.value(16).toString().toDouble();
        alarmLogInfo.setPS04(QString::number(ps04));

        double ps05 = query.value(17).toString().toDouble();
        alarmLogInfo.setPS05(QString::number(ps05));

        double ps06 = query.value(18).toString().toDouble();
        alarmLogInfo.setPS06(QString::number(ps06));

        double ps07 = query.value(19).toString().toDouble();
        alarmLogInfo.setPS07(QString::number(ps07));

        double ps08 = query.value(20).toString().toDouble();
        alarmLogInfo.setPS08(QString::number(ps08));

        double ps09 = query.value(21).toString().toDouble();
        alarmLogInfo.setPS09(QString::number(ps09));

        double ps10 = query.value(22).toString().toDouble();
        alarmLogInfo.setPS10(QString::number(ps10));

        double ps11 = query.value(23).toString().toDouble();
        alarmLogInfo.setPS11(QString::number(ps11));

        double ps12 = query.value(24).toString().toDouble();
        alarmLogInfo.setPS12(QString::number(ps12));

        double ps13 = query.value(25).toString().toDouble();
        alarmLogInfo.setPS13(QString::number(ps13));

        alarmLogInfo.setResult(query.value(26).toString());

        bool failCondition = false;
        QString failReason;

        if (battery1 < 25) { failCondition = true; failReason += "battery1, "; }
        if (battery2 < 25) { failCondition = true; failReason += "battery2, "; }
        if (mainTemp > 45) { failCondition = true; failReason += "mainTemp, "; }
        if (gasTemp > 45) { failCondition = true; failReason += "gasTemp, "; }
        if (batteryTemp > 45) { failCondition = true; failReason += "batteryTemp, "; }

        if (ie != "1:2" && ie != "2:1") {
            failCondition = true; failReason += "IE, ";
        }

        if ((ps01 < 0) || (ps01 > 10)) { failCondition = true; failReason += "PS01, "; }
        if ((ps02 < 0) || (ps02 > 10)) { failCondition = true; failReason += "PS02, "; }
        if ((ps03 < 0) || (ps03 > 10)) { failCondition = true; failReason += "PS03, "; }
        if ((ps04 < 0) || (ps04 > 10)) { failCondition = true; failReason += "PS04, "; }

        if ((ps05 < 0) || (ps05 > 160)) { failCondition = true; failReason += "PS05, "; }
        if ((ps06 < 0) || (ps06 > 160)) { failCondition = true; failReason += "PS06, "; }
        if ((ps07 < 0) || (ps07 > 160)) { failCondition = true; failReason += "PS07, "; }
        if ((ps08 < 0) || (ps08 > 160)) { failCondition = true; failReason += "PS08, "; }

        if ((ps09 < 0) || (ps09 > 100)) { failCondition = true; failReason += "PS09, "; }
        if ((ps10 < 0) || (ps10 > 100)) { failCondition = true; failReason += "PS10, "; }
        if ((ps11 < 0) || (ps11 > 100)) { failCondition = true; failReason += "PS11, "; }
        if ((ps12 < 0) || (ps12 > 100)) { failCondition = true; failReason += "PS12, "; }
        if ((ps13 < 0) || (ps13 > 100)) { failCondition = true; failReason += "PS13, "; }
        QString leakage = alarmLogInfo.getLeakage().trimmed().toLower();
        QString flow = alarmLogInfo.getFlow_sensor().trimmed().toLower();
        QString gas = alarmLogInfo.getFiveGas_analyser().trimmed().toLower();

        if (leakage != "pass") {
            failCondition = true;
            failReason += "Leak Test, ";
        }
        if (flow != "pass") {
            failCondition = true;
            failReason += "Flow Sensor, ";
        }
        if (gas != "pass") {
            failCondition = true;
            failReason += "5-Gas Analyzer, ";
        }
        failReason.remove(QRegExp(",\\s*$"));
        alarmLogInfo.setResult(failCondition ? "Fail ( " + failReason.trimmed() + " )" : "Success");

        // Store in memory list
        lstSystemData->insert(nCount, alarmLogInfo);
        nCount++;

        QSqlQuery updateQuery(m_database);
        updateQuery.prepare(R"(
            UPDATE tbl_packet2_new_
            SET
                leakage_test = :leakage,
                flow_sensor_test = :flow_sensor,
                five_gas_analyzer_result = :five_gas
            WHERE id = :id
        )");
        updateQuery.bindValue(":leakage", alarmLogInfo.getLeakage());
        updateQuery.bindValue(":flow_sensor", alarmLogInfo.getFlow_sensor());
        updateQuery.bindValue(":five_gas", alarmLogInfo.getFiveGas_analyser());
        updateQuery.bindValue(":id", alarmLogInfo.getId());

        if (!updateQuery.exec()) {
            qWarning() << "Failed to update tbl_packet2_new_: " << updateQuery.lastError().text();
        }

        QSqlQuery resultQuery(m_database);
        resultQuery.prepare(R"(
            UPDATE tbl_packet1_new
            SET result = :result
            WHERE id = :id
        )");
        resultQuery.bindValue(":result", alarmLogInfo.getResult());
        resultQuery.bindValue(":id", alarmLogInfo.getId());

        if (!resultQuery.exec()) {
            qWarning() << "Failed to update tbl_packet1_new: " << resultQuery.lastError().text();
        }
    }
}
void databaseManager::getProductData(QList<logInfo>* lstProductData)
{
    int nCount = 0;

    QSqlQuery query("SELECT * FROM tbl_product_entry_new", m_database);

    while (query.next())
    {
        logInfo item;

        item.setBomId(query.value(0).toString());
        item.setProdName(query.value(1).toString());

        item.setPartNo(query.value(2).toString());
        item.setPartDescription(query.value(3).toString());
        item.setActiveOrObsolete(query.value(4).toString());
        item.setManufacturer(query.value(5).toString());
        QDate mfgDate = query.value(6).toDate();
        QDate expiryDate = query.value(7).toDate();

        item.setMfgDate(mfgDate);
        item.setExpiryDate(expiryDate);

        item.setWarranty(query.value(8).toString());

        item.setUnitCost(query.value(9).toString());
        item.setQuantity(query.value(10).toString());
        item.setTotal(query.value(11).toString());

        lstProductData->insert(nCount, item);
        nCount++;
    }
}


void  databaseManager::getEventLogdata(QList<logInfo>* lstSystemData)
{
    // qDebug() << "DatabaseManager::getSystemLogData()";

    int       nCount = 0;

    QSqlQuery query("SELECT * FROM spselect_eventreport()", m_database);


    while( query.next() )
    {
        logInfo alarmLogInfo;
        alarmLogInfo.setId(query.value(0).toString());

        alarmLogInfo.setDate(query.value(1).toString());
        alarmLogInfo.setTime(query.value(2).toString());
        alarmLogInfo.setEventName(query.value(3).toString());
        double pip = query.value(4).toString().toDouble();
        alarmLogInfo.setPIP(QString::number(pip));

        double peep = query.value(5).toString().toDouble();
        alarmLogInfo.setPEEP(QString::number(peep));

        double o2 = query.value(6).toString().toDouble();
        alarmLogInfo.setO2(QString::number(o2));

        double tidalVolume = query.value(7).toString().toDouble();
        alarmLogInfo.setTidalVolume(QString::number(tidalVolume));

        double minuteVolume = query.value(8).toString().toDouble();
        alarmLogInfo.setMinutVolume(QString::number(minuteVolume));

        double rr = query.value(9).toString().toDouble();
        alarmLogInfo.setRR(QString::number(rr));

        alarmLogInfo.setIE(query.value(10).toString());

        double resistance = query.value(11).toString().toDouble();
        alarmLogInfo.setRes(QString::number(resistance));




        lstSystemData->insert(nCount,alarmLogInfo);
        nCount++;
    }
}

void  databaseManager::LiveDiagnosis(QList<logInfo>* lstSystemData)
{
    // qDebug() << "DatabaseManager::getSystemLogData()";

    int       nCount = 0;
    QSqlQuery query("SELECT * FROM spselect_eventreport()", m_database);

    while( query.next() )
    {
        logInfo alarmLogInfo;
        alarmLogInfo.setId(query.value(0).toString());

        alarmLogInfo.setDate(query.value(1).toString());
        alarmLogInfo.setTime(query.value(2).toString());
        alarmLogInfo.setEventName(query.value(3).toString());
        double pip = query.value(4).toString().toDouble();
        alarmLogInfo.setPIP(QString::number(pip));

        double peep = query.value(5).toString().toDouble();
        alarmLogInfo.setPEEP(QString::number(peep));

        double o2 = query.value(6).toString().toDouble();
        alarmLogInfo.setO2(QString::number(o2));

        double tidalVolume = query.value(7).toString().toDouble();
        alarmLogInfo.setTidalVolume(QString::number(tidalVolume));

        double minuteVolume = query.value(8).toString().toDouble();
        alarmLogInfo.setMinutVolume(QString::number(minuteVolume));

        double rr = query.value(9).toString().toDouble();
        alarmLogInfo.setRR(QString::number(rr));

        alarmLogInfo.setIE(query.value(10).toString());

        double resistance = query.value(11).toString().toDouble();
        alarmLogInfo.setRes(QString::number(resistance));


        lstSystemData->insert(nCount,alarmLogInfo);
        nCount++;
    }
}

QMap <QString, QString> databaseManager::getSystemDetails()
{
    QSqlQuery query("SELECT * FROM tblConfiguaration", m_database);

    while( query.next() )
    {
        m_lstSystemdetails.insert(query.value(0).toString(), query.value(1).toString());
    }

    // qDebug() << m_lstSystemdetails;

    return m_lstSystemdetails;
}

void databaseManager::getHourSystemLogData(QList<logInfo> *lstSystemData)
{
    // qDebug() << "DatabaseManager::getHourSystemLogData()";

    int       nCount = 0;
    QSqlQuery query("SELECT * FROM spSelect_eventreport()", m_database);

    while( query.next() )
    {
        logInfo HourLogInfo;
        HourLogInfo.setId(query.value(0).toString());

        HourLogInfo.setDate(query.value(1).toString());

        HourLogInfo.setTime(query.value(2).toString());
        HourLogInfo.setEventName(query.value(3).toString());
        double pip = query.value(4).toString().toDouble();
        HourLogInfo.setPIP(QString::number(pip));

        double peep = query.value(5).toString().toDouble();
        HourLogInfo.setPEEP(QString::number(peep));

        double o2 = query.value(6).toString().toDouble();
        HourLogInfo.setO2(QString::number(o2));

        double tidalVolume = query.value(7).toString().toDouble();
        HourLogInfo.setTidalVolume(QString::number(tidalVolume));

        double minuteVolume = query.value(8).toString().toDouble();
        HourLogInfo.setMinutVolume(QString::number(minuteVolume));

        double rr = query.value(9).toString().toDouble();
        HourLogInfo.setRR(QString::number(rr));

        HourLogInfo.setIE(query.value(10).toString());

        double resistance = query.value(11).toString().toDouble();
        HourLogInfo.setRes(QString::number(resistance));



        bool failCondition = false;
        QString failReason;
        if((pip < 8) || (pip > 12)) {failCondition = true; failReason += "Pip, "; }
        if ((peep < 4) || (peep > 6) ){failCondition = true; failReason += "Peep, ";}

        if(  (rr < 12) || (rr > 18) ){failCondition = true; failReason += "RR, ";}
        if((tidalVolume < 400) || (tidalVolume > 600)) {failCondition = true; failReason += "Tridal Volume, ";}
        failReason.remove(QRegExp(",\\s*$"));

        HourLogInfo.setResult(failCondition ? "Fail ( "+failReason.trimmed()+" )" : "Success");


        lstSystemData->insert(nCount,HourLogInfo);

        nCount++;
    }
}

healthInfo databaseManager::getHealthStatus(QString subId)
{
    healthInfo objHealthInfo;

    QSqlQuery query(m_database);

    query.prepare("SELECT * FROM tbl_submodule WHERE SubModuleId = :subId");
    query.bindValue(":subId", subId);
    if (!query.exec()) {
        qWarning() << "Query execution failed:" << query.lastError().text();

    }

    while (query.next())
    {
        objHealthInfo.m_SubModuleId = subId;
        objHealthInfo.m_healthStatus = query.value(1).toInt();
        objHealthInfo.m_errorInfo = query.value(2).toString();
        qDebug() << "SubModule :" << objHealthInfo.m_errorInfo;
    }

    return objHealthInfo;
}

void databaseManager::setFirmwareStatus(bool bStatus)
{
    // qDebug() << "DatabaseManager::setFirmwareStatus" << bStatus;

    m_bHealthStatus = bStatus;
}

databaseManager *databaseManager::instance()
{
    if( m_pThis == nullptr ) // avoid creation of new instances
        m_pThis = new databaseManager;

    return m_pThis;

}

QObject *databaseManager::qmlInstance(QQmlEngine *engine, QJSEngine *scriptEngine)
{
    Q_UNUSED(engine);
    Q_UNUSED(scriptEngine);


    return databaseManager::instance();
}
QVariantList databaseManager::loadAllRows() {
    QVariantList result;




    QSqlQuery query(m_database);
    if (!query.exec("SELECT \"Id\", prod_name, part_no, part_description, active_or_obsolete, manufacturer, mfg_date, expiry_date, warranty, unit_cost, quantity, total FROM public.tbl_product_entry_new;")) {
        qWarning() << "Query failed:" << query.lastError().text();
        return result;
    }

    while (query.next()) {
        QVariantMap row;
        row["Id"] = query.value(0).toInt();
        row["prod_name"] = query.value(1).toString();

        row["Part_no"] = query.value(2).toString();
        row["Part_description"] = query.value(3).toString();
        row["Active_or_obsolete"] = query.value(4).toString();
        row["Manufacturer"] = query.value(5).toString();
        QDate mfgDate = query.value(6).toDate();
        QDate expiryDate = query.value(7).toDate();

        row["mfg_date"] = mfgDate.toString("yyyy-MM-dd");
        row["expiry_date"] = expiryDate.toString("yyyy-MM-dd");
        row["warranty"] = query.value(8).toString();
        row["Unit_cost"] = query.value(9).toString();
        row["Quantity"] = query.value(10).toString();
        row["Total"] = query.value(11).toString();
        result.append(row);
    }
    return result;

}

bool databaseManager::clearAllRows()
{
    if (!m_database.isOpen()) {
        qDebug() << "Database is not open!";
        return false;
    }

    QSqlQuery query(m_database);
    if (!query.exec("DELETE FROM tbl_product_entry_new")) {
        qDebug() << "Failed to clear table:" << query.lastError().text();
        return false;
    }

    return true;
}

bool databaseManager::insertRow( const QString id,const QString prod_name,const QString &part_no,const QString &part_description,const QString &active_or_obsolete,const QString &manufacturer, QDate mfg_date,QDate expiry_date,const QString warranty,const QString &unit_cost, const QString &quantity, const QString &total) {
    if (!m_database.isOpen()) {
        qWarning() << "Database not open!";
        return false;
    }

    QSqlQuery query(m_database);
    query.prepare("INSERT INTO tbl_product_entry_new ( \"Id\",prod_name, part_no, part_description, active_or_obsolete, manufacturer,mfg_date,expiry_date,warranty, unit_cost, quantity, total) "
                  "VALUES ( :id,:prod_name, :part_no, :part_description, :active_or_obsolete, :manufacturer, :mfg_date,:expiry_date,:warranty ,:unit_cost, :quantity, :total)");
    query.bindValue(":id", id);
    query.bindValue(":prod_name", prod_name);

    query.bindValue(":part_no", part_no);
    query.bindValue(":part_description", part_description);
    query.bindValue(":active_or_obsolete", active_or_obsolete);
    query.bindValue(":manufacturer", manufacturer);
    query.bindValue(":mfg_date", mfg_date);
    query.bindValue(":expiry_date", expiry_date);
    query.bindValue(":warranty", warranty);

    query.bindValue(":unit_cost", unit_cost);
    query.bindValue(":quantity", quantity);
    query.bindValue(":total", total);
    // qDebug() << "Inserted" ;
    if (!query.exec()) {
        qDebug() << "Insert error:" << query.lastError().text();
        return false;
    }
    return true;
}

// bool databaseManager::updateRow(int id, const QString &productName, const QString &quantity, const QString &cost, const QString &total)
// {
//     if (!m_database.isOpen()) {
//         qWarning() << "Database not open!";
//         return false;
//     }

//     QSqlQuery query(m_database);
//     query.prepare("UPDATE tbl_bom SET product_name = :product_name, quantity = :quantity, cost = :cost, total = :total WHERE id = :id");

//     query.bindValue(":product_name", productName);
//     query.bindValue(":quantity", quantity);
//     query.bindValue(":cost", cost);
//     query.bindValue(":total", total);
//     query.bindValue(":id", id);

//     if (!query.exec()) {
//         qDebug() << "Update error:" << query.lastError().text();
//         return false;
//     }

//     return true;
// }

/*
void databaseManager::insertRecord( )
{
    QSqlQuery query;

    query.prepare("INSERT INTO Reliability_Prediction ("
                  "SrNo, Date, Time, PS1_Failure_Percent, PS2_Failure_Percent, PS3_Failure_Percent, "
                  "PS4_Failure_Percent, PS5_Failure_Percent, PS6_Failure_Percent, PS7_Failure_Percent, "
                  "PS8_Failure_Percent, PS9_Failure_Percent, PS10_Failure_Percent, PS11_Failure_Percent, "
                  "PS12_Failure_Percent, PS13_Failure_Percent, GasAnalyserFailurePercent, "
                  "FlowSensor_Failure_Percent, PressureRegulator_Failure_Percent, "
                  "PressureTransducer_Failure_Percent, O2Sensor_Failure_Percent, CO2Sensor_Failure_Percent, "
                  "System_Failure_Percent, PredictionResult) "

                  "VALUES (:SrNo, :Date, :Time, :PS1FailPercent, :PS2FailPercent, :PS3FailPercent, "
                  ":PS4FailPercent, :PS5FailPercent, :PS6FailPercent, :PS7FailPercent, "
                  ":PS8FailPercent, :PS9FailPercent, :PS10FailPercent, :PS11FailPercent, "
                  ":PS12FailPercent, :PS13FailPercent, :GasAnalyserFiO2FailPercent, "
                  ":FlowSensorFailPercent, :PressureRegulatorFailPercent, "
                  ":PressureTransducerFailPercent, :O2SensorFailPercent, :CO2SensorFailPercent, "
                  ":SystemFailPercent, :PredictionResult)");

    query.bindValue(":Id", 1);
    query.bindValue(":Date", "2025-04-25");
    query.bindValue(":Time", "10:30:00");
    query.bindValue(":PS1FailPercent", 0.5);
    query.bindValue(":PS2FailPercent", 0.3);
    query.bindValue(":PS3FailPercent", 0.2);
    query.bindValue(":PS4FailPercent", 0.1);
    query.bindValue(":PS5FailPercent", 0.4);
    query.bindValue(":PS6FailPercent", 0.6);
    query.bindValue(":PS7FailPercent", 0.7);
    query.bindValue(":PS8FailPercent", 0.8);
    query.bindValue(":PS9FailPercent", 0.9);
    query.bindValue(":PS10FailPercent", 1.0);
    query.bindValue(":PS11FailPercent", 1.1);
    query.bindValue(":PS12FailPercent", 1.2);
    query.bindValue(":PS13FailPercent", 1.3);
    query.bindValue(":GasAnalyserFailPercent", 1.4);
    query.bindValue(":FlowSensorFailPercent", 1.5);
    query.bindValue(":PressureRegulatorFailPercent", 1.6);
    query.bindValue(":PressureTransducerFailPercent", 1.7);
    query.bindValue(":O2SensorFailPercent", 1.8);
    query.bindValue(":CO2SensorFailPercent", 1.9);
    query.bindValue(":SystemFailPercent", 2.0);
    query.bindValue(":PredictionResult", "Normal");

    if (!query.exec())
    {
        qDebug() << "Error inserting record:" ;
    }
    else
    {
        qDebug() << "Record inserted successfully!";
    }
}


// Prediction of Ventilator Components are going to be stopped their working is based on 2 factors
// 1] Prediction From The Expiry Date(Life Span) of Product
// 2] Prediction From the Values Of various components Stored in database.
// Prediction of Ventilator Components are going to be stopped their working is based on 2 factors
// 1] Prediction From The Expiry Date(Life Span) of Product
// 2] Prediction From the Values Of various components Stored in database.
void  databaseManager::predict( char nPatientType , int nAge ) // 'C' : Child , 'M' : Male , 'F' : Female
{
    qDebug() << "\nIn Function predictReliability( ) : ";

    // 1] Prediction From Expiry Date of Product
    QSqlQuery query;

    query.prepare("SELECT * FROM DeviceSettings");
    query.exec();

    // Get Current Date
    QString szError;
    QDate   currDate = QDate::currentDate();

    while( query.next() )
    {
        QDate szExpDate = query.value(3).toDate();
        QDate szExpDateBef5Days = szExpDate.addDays( -5 );

        // Check If Expiry Date ie close OR Passed
        if( currDate >= szExpDateBef5Days && currDate < szExpDate )
        {
            QString szDeviceName = query.value(1).toString();
            szError += "Device '";
            szError += szDeviceName ;
            szError += "' Expiry Date is close !\nDevice Should Be Replaced Soon !\n";
        }
        else if( currDate > szExpDate )
        {
            QString szDeviceName = query.value(1).toString();
            szError += "Expiry Date of Device '";
            szError += szDeviceName ;
            szError += "' is passed already !\nDevice Should Be Replaced Immediately !\n";
        }
    }

    // 2] Prediction Based On Values of Spceific components stored in database table
    float   nPS1_4_Max = 10, nPS5_8_Max = 160, nPS9_12_Max = 100,
            nPS1, nPS2, nPS3, nPS4, nPS5, nPS6, nPS7, nPS8, nPS9, nPS10, nPS11, nPS12, nPS13, nO2Val = 0, nCO2Val = 0,
            nLung_Comp = 0, nLung_Res = 0 , nAtmo_Pressure = 0, nBreath_Count = 0;

    float   nPS1_Fail = 0, nPS2_Fail = 0, nPS3_Fail = 0, nPS4_Fail = 0, nPS5_Fail = 0,
            nPS6_Fail = 0, nPS7_Fail = 0, nPS8_Fail = 0, nPS9_Fail = 0, nPS10_Fail = 0,
            nPS11_Fail = 0, nPS12_Fail = 0, nPS13_Fail = 0;
    float   nO2_Sensor_Fail = 0, nCO2_Sensor_Fail = 0, nGasAnalyser_Fail = 0, nPressure_Regulator_Fail = 0, nPressure_Transducer_Fail = 0,
            nFlow_Sensor_Fail = 0 , nLung_Compl_Fail = 0 , nLung_Res_Fail = 0 , nAtmo_Pressure_Fail = 0 , nBreath_Count_Fail = 0 , nPatient_Mouth_Temp_Fail = 0 ;
    unsigned long  nTotRecord = 0 ;
    bool    bOk ;

    QSqlQuery query1( "SELECT * FROM tbl_Packet1" );
    QSqlQuery query2( "SELECT * FROM tbl_packet2" );

    query1.exec();
    query2.exec();

    // Read all Records may be 1 hour or multiple hours
    while( query1.next() )
    {
        // Get Sequence Number
        int  nSeqNumber1 = query1.value(4).toInt( &bOk );
        bool bFound_Pkt2 = false ;

        // Gas Sensor Values
        nO2Val  = query1.value(12).toInt( &bOk );
        nCO2Val = query1.value(11).toInt( &bOk );

        // Get Sequence Number Of Packet2
        query2.first();
        while( query2.next() )
        {
            int nSeqNumber2 = query1.value(4).toInt( &bOk );
            if( nSeqNumber2 != nSeqNumber1 )
                continue;

            // Get data from Packet2
            nPS1   = query2.value(6).toDouble( &bOk );
            nPS2   = query2.value(7).toDouble( &bOk );
            nPS3   = query2.value(8).toDouble( &bOk );
            nPS4   = query2.value(9).toDouble( &bOk );
            nPS5   = query2.value(10).toDouble( &bOk );
            nPS6   = query2.value(11).toDouble( &bOk );
            nPS7   = query2.value(12).toDouble( &bOk );
            nPS8   = query2.value(13).toDouble( &bOk );
            nPS9   = query2.value(14).toDouble( &bOk );
            nPS10  = query2.value(15).toDouble( &bOk );

            // Get values from Packet1
            nPS11  = query1.value(5).toDouble( &bOk );
            nPS12  = query1.value(6).toDouble( &bOk );
            nPS13  = query1.value(9).toDouble( &bOk );

            // Atmospheric Temparature
            nAtmo_Pressure = query1.value(16).toDouble( &bOk );

            // Lungs Values
            nLung_Comp = query2.value(17).toInt( &bOk );
            nLung_Res  = query2.value(18).toInt( &bOk );

            bFound_Pkt2 = true ;
            break;
        }

        if( bFound_Pkt2 == false )
            continue;

        // 1] Analyse 'Pressure Sensors' Values
        // If Pressure Sensors fomr P1 - P4 are having max 10 Bars, Those are going to be Mulfunctioned
        if( nPS1 < 0 || nPS1 > nPS1_4_Max )
            nPS1_Fail++;

        if( nPS2 < 0 || nPS2 > nPS1_4_Max )
            nPS2_Fail++;

        if( nPS3 < 0 || nPS3 > nPS1_4_Max )
            nPS3_Fail++;

        if( nPS4 < 0 || nPS4 > nPS1_4_Max )
            nPS4_Fail++;

        if( nPS5 < 0 || nPS5 > nPS5_8_Max )
            nPS5_Fail++;

        if( nPS6 < 0 || nPS6 > nPS5_8_Max )
            nPS6_Fail++;

        if( nPS7 < 0 || nPS7 > nPS5_8_Max )
            nPS7_Fail++;

        if( nPS8 < 0 || nPS8 > nPS5_8_Max )
            nPS8_Fail++;

        if( nPS9 < 0 || nPS9 > nPS9_12_Max )
            nPS9_Fail++;

        if( nPS10 < 0 || nPS10 > nPS9_12_Max )
            nPS10_Fail++;

        if( nPS11 < 0 || nPS11 > nPS9_12_Max )
            nPS11_Fail++;

        if( nPS12 < 0 || nPS12 > nPS9_12_Max )
            nPS12_Fail++;

        if( nPS13 < 0 || nPS13 > nPS5_8_Max )
            nPS13_Fail++;

        if( nO2Val < 21 )
            nO2_Sensor_Fail++;

        if( nAtmo_Pressure< 15 || nAtmo_Pressure > 30 ) //  15 Deg - 30 Deg
            nAtmo_Pressure_Fail++;

        if( nCO2Val < 0 || nCO2Val > 40000 )
            nCO2_Sensor_Fail++;

        if( nCO2Val < 0 || nCO2Val > 40000 )
            nCO2_Sensor_Fail++;

        if( nCO2Val < 0 || nCO2Val > 40000 )
            nCO2_Sensor_Fail++;

        // Count Breaths at every Minute : Range 12 - 20 Breaths per Minute
        if( nTotRecord % 6000 == 0 ) // 1 Minute Complete
        {
            // If Child : Valid Range
            if( nPatientType == 'C' )
            {
                if( nAge < 1 ) // Upto 1 Year : 30-60 Breaths / Minute
                {
                    if( nBreath_Count < 30 || nBreath_Count > 60 )
                        nBreath_Count_Fail++;
                }
                if( nAge <= 12  ) // Upto 1 Year : 30-60 Breaths / Minute
                {
                    if( nBreath_Count < 18 || nBreath_Count > 30 )
                        nBreath_Count_Fail++;
                }
                if( nAge <= 18 ) // Upto 1 Year : 30-60 Breaths / Minute
                {
                    if( nBreath_Count < 12 || nBreath_Count > 20 )
                        nBreath_Count_Fail++;
                }
                else
                    nPatientType = 'A';
            }

            if( nPatientType == 'M' || nPatientType == 'A' )
            {
                if( nBreath_Count < 0 || nBreath_Count > 72 )
                    nBreath_Count_Fail++;
            }
            else if( nPatientType == 'F' || nPatientType == 'A' )
            {
                if( nBreath_Count < 0 || nBreath_Count > 72 )
                    nBreath_Count_Fail++;
            }
        }

        nTotRecord++;
    }

    // 1] Derive Total Number of Hours
    double nTotalHours = nTotRecord / 360000 ;

    // 2] Make additions of all failures in a hour
    double nTotFails = nPS1_Fail + nPS2_Fail + nPS3_Fail + nPS4_Fail + nPS5_Fail + nPS6_Fail + nPS7_Fail + nPS8_Fail + nPS9_Fail + nPS10_Fail + nPS11_Fail + nPS12_Fail + nPS13_Fail +
                      nO2_Sensor_Fail + nCO2_Sensor_Fail + nGasAnalyser_Fail + nPressure_Regulator_Fail + nPressure_Transducer_Fail ;

    // 3] Calculate Mean Time Between Failures MTBF in Hours
    double nMTBF = nTotalHours / nTotFails ; // Hours : To Be of Product's LifeSpan

    // ------------- Service Mode Reliability Prediction Report Creation Section --------------------------------
    // 1] Open the Service Mode Config File in current directory : For getting service mode database information
    QString     szSettgFile = QDir::currentPath() + "/ServiceMode_Config.ini";
    QSettings   settings( szSettgFile , QSettings::IniFormat );

    qDebug()<< "\nService Mode Setting File : "<< szSettgFile ;
    qDebug()<< "\n";
    settings.beginGroup("Database");
    QString connectString = settings.value("ConnectionString","").toString();
    settings.endGroup();

    qDebug() << "\nService Mode Database connection string : " << connectString;

    // 2] Open Servicemode database
    QSqlDatabase dbServiceMode = QSqlDatabase::addDatabase("QODBC");

    dbServiceMode.setDatabaseName( connectString.toLatin1() );
    if( !dbServiceMode.open() )
    {
        qDebug() << "\nFailed To Open Service Mode Database !";
        return;
    }

    qDebug() << "\nIn Function Predict() : Connected To Database : "<< dbServiceMode.databaseName();

    // 3] Set the field strings properly
    QSqlQuery SMquery( dbServiceMode );

    SMquery.prepare( "INSERT INTO Reliability_Prediction ( Id, Date, Time, PS1_Failure_Percent, PS2_Failure_Percent, PS3_Failure_Percent, PS4_Failure_Percent, PS5_Failure_Percent, PS6_Failure_Percent, PS7_Failure_Percent, PS8_Failure_Percent, PS9_Failure_Percent, PS10_Failure_Percent, PS11_Failure_Percent, PS12_Failure_Percent, PS13_Failure_Percent, GasAnalyser_Failure_Percent, FlowSensor_Failure_Percent, Pressure_Regulator_Failure_Percent, O2Sensor_Failure_Percent, CO2Sensor_Failure_Percent, System_Failure_Percent, Prediction_Result) VALUES( :Id, :Date, :Time, :PS1_Failure_Percent, :PS2_Failure_Percent, :PS3_Failure_Percent, :PS4_Failure_Percent, :PS5_Failure_Percent, :PS6_Failure_Percent, :PS7_Failure_Percent, :PS8_Failure_Percent, :PS9_Failure_Percent, :PS10_Failure_Percent, :PS11_Failure_Percent, :PS12_Failure_Percent, :PS13_Failure_Percent, :GasAnalyser_Failure_Percent, :FlowSensor_Failure_Percent, :Pressure_Regulator_Failure_Percent, :O2Sensor_Failure_Percent, :CO2Sensor_Failure_Percent, :System_Failure_Percent, :Prediction_Result)" );

    SMquery.bindValue( ":Id", 1 );
    SMquery.bindValue( ":Date" , "10-10-2025" );
    SMquery.bindValue( ":Time" , "10:10:25" );

    SMquery.bindValue( ":PS1_Failure_Percent"  , nPS1_Fail  );
    SMquery.bindValue( ":PS2_Failure_Percent"  , nPS2_Fail  );
    SMquery.bindValue( ":PS3_Failure_Percent"  , nPS3_Fail  );
    SMquery.bindValue( ":PS4_Failure_Percent"  , nPS4_Fail  );
    SMquery.bindValue( ":PS5_Failure_Percent"  , nPS5_Fail  );
    SMquery.bindValue( ":PS7_Failure_Percent"  , nPS7_Fail  );
    SMquery.bindValue( ":PS8_Failure_Percent"  , nPS8_Fail  );
    SMquery.bindValue( ":PS9_Failure_Percent"  , nPS9_Fail  );
    SMquery.bindValue( ":PS10_Failure_Percent" , nPS10_Fail );
    SMquery.bindValue( ":PS11_Failure_Percent" , nPS11_Fail );
    SMquery.bindValue( ":PS12_Failure_Percent" , nPS12_Fail );
    SMquery.bindValue( ":PS13_Failure_Percent" , nPS13_Fail );

    SMquery.bindValue( ":GasAnalyser_Failure_Percent", nGasAnalyser_Fail );
    SMquery.bindValue( ":FlowSensor_Failure_Percent", nFlow_Sensor_Fail );
    SMquery.bindValue( ":Pressure_Regulator_Failure_Percent", nPressure_Regulator_Fail );
    SMquery.bindValue( ":O2Sensor_Failure_Percent", nO2_Sensor_Fail );
    SMquery.bindValue( ":CO2Sensor_Failure_Percent", nCO2_Sensor_Fail );
    SMquery.bindValue( ":System_Failure_Percent", nTotFails );
    SMquery.bindValue( ":Prediction_Result", 10.50 );

    if( !SMquery.exec() )
    {
        qDebug() << "Error inserting record !";
        return;
    }

    // 4] Finally Close the ServiceModed database
    dbServiceMode.close();
}
*/
