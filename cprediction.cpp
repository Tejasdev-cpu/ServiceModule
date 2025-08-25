#include "cprediction.h"
#include <QSettings>
#include <QDate>
#include <QDir>
#include <QSqlError>
#include <QDebug>

CPrediction::CPrediction(QObject *parent)
    : QObject{parent}
{


}

// Description : Gets Total No. Of Records for Creating Unique id
unsigned int CPrediction::getTableRecordsCount( QSqlQuery& sqlQuery , const QString &tableName)
{
    sqlQuery.prepare( QString("SELECT COUNT(*) FROM %1").arg(tableName) );

    if( !sqlQuery.exec() )
    {
        qDebug() << "Error executing query:" ;
        return -1;
    }

    if( sqlQuery.next() )
        return sqlQuery.value(0).toUInt();

    return 0;
}

// Prediction of Ventilator Components that is when going to be stopped their working is based on 2 factors
// 1] Prediction From The Expiry Date(Life Span) of Product.
// 2] Prediction From the Values Of various components( Data fetched from database ).
void CPrediction::predict( int nPatientType , int nAge , QVector<QString>& failures , QVector<QString>& compMTBF , QString& sysPredictResult )
{
    qDebug() << "\nIn Function predictReliability( ) : ";

    // 1] Open the Service Mode Config File in current directory : For getting service mode database information
    QString     szSettgFile = "C:/Config.ini";
    QSettings   settings( szSettgFile , QSettings::IniFormat );

    qDebug()<< "\nService Mode Setting File : "<< szSettgFile ;
    qDebug()<< "\n";
    settings.beginGroup("Database");
    QString  connectString = settings.value("ConnectionString","").toString();
    settings.endGroup();

    qDebug() << "\nService Mode : Database connection string : " << connectString ;

    // 2] Open Servicemode database
    QSqlDatabase dbDatabase = QSqlDatabase::addDatabase("QODBC");

    dbDatabase.setDatabaseName( connectString.toLatin1() );
    if( !dbDatabase.open() )
    {
        qDebug() << "\nFailed To Open Database !";
        return;
    }

    // 2] Prediction Based On Values of Spceific components stored in database table
    double   nPS1_4_Max = 10, nPS5_8_Max = 160, nPS9_12_Max = 100,
             nPS1 = 0 , nPS2 = 0 , nPS3 = 0 , nPS4 = 0 , nPS5 = 0 , nPS6 = 0 , nPS7 = 0 , nPS8 = 0 , nPS9 = 0 , nPS10 = 0 , nPS11 = 0 , nPS12 = 0 , nPS13 = 0 , nO2Val = 0, nCO2Val = 0,
             nLung_Comp = 0, nLung_Res = 0, nAtmo_Pressure = 0, nBreath_Count = 0;

    double   nPS1_Fail = 0, nPS2_Fail = 0, nPS3_Fail = 0, nPS4_Fail = 0, nPS5_Fail = 0,
             nPS6_Fail = 0, nPS7_Fail = 0, nPS8_Fail = 0, nPS9_Fail = 0, nPS10_Fail = 0,
             nPS11_Fail = 0, nPS12_Fail = 0, nPS13_Fail = 0;
    double   nO2_Sensor_Fail  = 0, nCO2_Sensor_Fail = 0, nGasAnalyser_Fail = 0, nPressure_Regulator_Fail = 0, nFlow_Sensor_Fail = 0,
             nLung_Compl_Fail = 0, nLung_Res_Fail = 0, nAtmo_Pressure_Fail = 0, nBreath_Count_Fail = 0, nPatient_Mouth_Temp_Fail = 0;
    unsigned long  nTotRecord = 0;
    long int nLastIndex = 0;
    bool     bOk;

    QSqlQuery query1( dbDatabase );

    query1.prepare( "SELECT * FROM tbl_Packet1" );
    query1.exec();

    // Read all Records may be 1 hour or multiple hours
    while( query1.next() )
    {
        // Get Packet Sequence Number
        nLastIndex = query1.value(4).toInt( &bOk );
        qDebug()<<"Sequence Number: "<< query1.value(4);
        qDebug()<<"\n";

        // Get values from Packet1
        nPS11   = query1.value(9).toDouble( &bOk );
        nPS12   = query1.value(10).toDouble( &bOk );
        nPS13   = query1.value(13).toDouble( &bOk );

        // Gas Sensor Values
        nO2Val  = query1.value(11).toInt( &bOk );
        nCO2Val = query1.value(12).toInt( &bOk );

        if( nO2Val < 21 )
            nO2_Sensor_Fail++;

        if( nCO2Val < 0 || nCO2Val > 40000 )
            nCO2_Sensor_Fail++;

        // Count Breaths at every Minute : Range 12 - 20 Breaths per Minute
        if( nTotRecord % 6000 != 0 ) // 1 Minute Complete
        {
            nTotRecord++;
            continue;
        }

        // If Child : Valid Range
        nBreath_Count = query1.value(16).toInt( &bOk );

        if( nPatientType == 0 ) // Child
        {
            if( nAge < 1 ) // Upto 1 Year : 30-60 Breaths / Minute
            {
                if( nBreath_Count < 30 || nBreath_Count > 60 )
                    nBreath_Count_Fail++;
            }
            if( nAge <= 12  ) // Upto 12 Years : 18- 30 Breaths / Minute
            {
                if( nBreath_Count < 18 || nBreath_Count > 30 )
                    nBreath_Count_Fail++;
            }
            if( nAge <= 18 ) // Upto 18 Years : 12-20 Breaths / Minute
            {
                if( nBreath_Count < 12 || nBreath_Count > 20 )
                    nBreath_Count_Fail++;
            }
            else
                nPatientType = 3;
        }

        if( nPatientType == 1 || nPatientType == 3 ) // Male
        {
            if( nBreath_Count < 0 || nBreath_Count > 72 )
                nBreath_Count_Fail++;
        }
        else if( nPatientType == 2 || nPatientType == 3 ) // Female
        {
            if( nBreath_Count < 0 || nBreath_Count > 72 )
                nBreath_Count_Fail++;
        }

        nTotRecord++;
    }

    // Get Packet1's Last Sequence Number
    // QVariant  szPktLastInd = query1.value(4).toString();

    qDebug()<< "Last Packet1 Index : "<< nLastIndex ;
    qDebug()<< "\n";

    // Clear Query
    query1.clear();

    // Get Sequence Number Of Packet2
    QSqlQuery query2( dbDatabase );

    query2.prepare( "SELECT * FROM tbl_packet2" );
    query2.exec();

    while( query2.next() )
    {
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

        // Atmospheric Temparature
        nAtmo_Pressure = query2.value(16).toDouble( &bOk );

        // Lungs Values
        nLung_Comp = query2.value(17).toInt( &bOk );
        nLung_Res  = query2.value(18).toInt( &bOk );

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
    }

    dbDatabase.close();

    // 1] Formula : Derive Total Number of Hours
    double nTotalHours = (double) ( nTotRecord * 10 ) / 360000 ;

    // 2] Formula : Make additions of all failures in a hour
    double nTotFails = nPS1_Fail + nPS2_Fail + nPS3_Fail + nPS4_Fail + nPS5_Fail + nPS6_Fail + nPS7_Fail + nPS8_Fail + nPS9_Fail + nPS10_Fail + nPS11_Fail + nPS12_Fail + nPS13_Fail +
                       nO2_Sensor_Fail + nCO2_Sensor_Fail + nGasAnalyser_Fail + nPressure_Regulator_Fail ;

    // 3] Calculate Mean Time Between Failures MTBF in Hours
    double nMTBF = 0 ;
    if( nTotFails > 0 ) // For Avoiding 'Divide By Zero' Error
        nMTBF = nTotalHours / nTotFails ; // Hours : To Be of Product's LifeSpan

    qDebug()<< "\nTotal Records : "<< nTotRecord ;
    qDebug()<< "\nTotal Hours : "<< nTotalHours ;
    qDebug()<< "\nTotal Fails : "<< nTotFails ;
    qDebug()<< "\nPrediction Hours : "<< nMTBF ;
    qDebug()<< "\n" ;

    // Get The MTTBF of all components
    double nVal = 0;

    QString szMtbf = "Max. Lifespan";
    if( nPS1_Fail > 0 )
    {
        nVal = nTotalHours / nPS1_Fail ;
        szMtbf = QString::number( nVal );
    }
    compMTBF.push_back( szMtbf );

    szMtbf = "Max. Lifespan";
    if( nPS2_Fail > 0 )
    {
         nVal = nTotalHours / nPS2_Fail ;
         szMtbf = QString::number( nVal );
    }

    compMTBF.push_back( szMtbf );

    szMtbf = "Max. Lifespan";
    if( nPS3_Fail > 0 )
    {
        nVal   = nTotalHours / nPS3_Fail ;
        szMtbf = QString::number( nVal );
    }
    compMTBF.push_back( szMtbf );

    szMtbf = "Max. Lifespan";
    if( nPS4_Fail > 0 )
    {
        nVal = nTotalHours / nPS4_Fail ;
        szMtbf = QString::number( nVal );
    }
    compMTBF.push_back( szMtbf );

    szMtbf = "Max. Lifespan";
    if( nPS5_Fail > 0 )
    {
        nVal = nTotalHours / nPS5_Fail ;
        szMtbf = QString::number( nVal );
    }

    compMTBF.push_back( szMtbf );

    szMtbf = "Max. Lifespan";
    if( nPS6_Fail > 0 )
    {
        nVal = nTotalHours / nPS6_Fail ;
        szMtbf = QString::number( nVal );
    }
    compMTBF.push_back( szMtbf );

    szMtbf = "Max. Lifespan";
    if( nPS7_Fail > 0 )
    {
        nVal = nTotalHours / nPS7_Fail ;
        szMtbf = QString::number( nVal );
    }
    compMTBF.push_back( szMtbf );

    szMtbf = "Max. Lifespan";
    if( nPS8_Fail > 0 )
    {
        nVal = nTotalHours / nPS8_Fail ;
        szMtbf = QString::number( nVal );
    }
    compMTBF.push_back( szMtbf );

    szMtbf = "Max. Lifespan";
    if( nPS9_Fail > 0 )
    {
       nVal = nTotalHours / nPS9_Fail ;
       szMtbf = QString::number( nVal );
    }
    compMTBF.push_back( szMtbf );

    szMtbf = "Max. Lifespan";
    if( nPS10_Fail > 0 )
    {
        nVal = nTotalHours / nPS10_Fail ;
        szMtbf = QString::number( nVal );
    }
    compMTBF.push_back( szMtbf );

    szMtbf = "Max. Lifespan";
    if( nPS11_Fail > 0 )
    {
        nVal = nTotalHours / nPS11_Fail ;
        szMtbf = QString::number( nVal );
    }
    compMTBF.push_back( szMtbf );

    szMtbf = "Max. Lifespan";
    if( nPS12_Fail > 0 )
    {
        nVal = nTotalHours / nPS12_Fail ;
        szMtbf = QString::number( nVal );
    }
    compMTBF.push_back( szMtbf );

    szMtbf = "Max. Lifespan";
    if( nPS13_Fail > 0 )
    {
        nVal = nTotalHours / nPS13_Fail ;
        szMtbf = QString::number( nVal );
    }
    compMTBF.push_back( szMtbf );

    szMtbf = "Max. Lifespan";
    if( nGasAnalyser_Fail > 0 )
    {
        nVal = nTotalHours / nGasAnalyser_Fail ;
        szMtbf = QString::number( nVal );
    }
    compMTBF.push_back( szMtbf );

    szMtbf = "Max. Lifespan";
    if( nFlow_Sensor_Fail > 0 )
    {
        nVal = nTotalHours / nFlow_Sensor_Fail ;
        szMtbf = QString::number( nVal );
    }
    compMTBF.push_back( szMtbf );

    szMtbf = "Max. Lifespan";
    if( nPressure_Regulator_Fail > 0 )
    {
        nVal = nTotalHours / nPressure_Regulator_Fail ;
        szMtbf = QString::number( nVal );
    }
    compMTBF.push_back( szMtbf );

    qDebug()<<"Gas Analyser Fail : "<< nGasAnalyser_Fail;
    qDebug()<<"Flow Sensor Fail : "<< nFlow_Sensor_Fail;
    qDebug()<<"CO2 Fail : "<< nCO2_Sensor_Fail;
    qDebug()<<"O2 Fail : "<< nO2_Sensor_Fail;

    szMtbf = "Max. Lifespan";
    if( nO2_Sensor_Fail > 0 )
    {
        nVal = nTotalHours / nO2_Sensor_Fail ;
        szMtbf = QString::number( nVal );
    }
    compMTBF.push_back( szMtbf );

    szMtbf = "Max. Lifespan";
    if( nCO2_Sensor_Fail > 0 )
    {
        nVal = nTotalHours / nCO2_Sensor_Fail ;
        szMtbf = QString::number( nVal );
    }
    compMTBF.push_back( szMtbf );

    // ------------- Service Mode Reliability Prediction Report Creation Section --------------------------------
    // 1] Open the Service Mode Config File in current directory : For getting service mode database information
    QString     szSetgFile = QDir::currentPath() + "/ServiceMode_Config.ini" ;
    QSettings   settg ( szSetgFile , QSettings::IniFormat );

    qDebug() << "\nService Mode Setting File : " << szSetgFile ;
    qDebug() << "\n";
    settg.beginGroup("Database");
    QString  szConnect = settg.value("ConnectionString","").toString();
    settg.endGroup();

    qDebug() << "\nService Mode Database connection string : " << szConnect ;

    // 2] Open Servicemode database
    QSqlDatabase dbServiceMode = QSqlDatabase::addDatabase("QODBC");

    dbServiceMode.setDatabaseName( szConnect.toLatin1() );
    if( !dbServiceMode.open() )
    {
        qDebug() << "\nFailed To Open Service Mode Database !";
        return;
    }

    qDebug() << "\nIn Function Predict() : Connected To Database : "<< dbServiceMode.databaseName();

    // 3] Set the field strings properly
    QSqlQuery SMquery( dbServiceMode );

    unsigned int nTabRecCount = getTableRecordsCount( SMquery , "Reliability_Prediction" ) + 1;

    SMquery.prepare( "INSERT INTO Reliability_Prediction ( Id, Date, Time, Packet1_Last_Index, PS1_Failure_Percent, PS2_Failure_Percent, PS3_Failure_Percent, PS4_Failure_Percent, PS5_Failure_Percent, PS6_Failure_Percent, PS7_Failure_Percent, PS8_Failure_Percent, PS9_Failure_Percent, PS10_Failure_Percent, PS11_Failure_Percent, PS12_Failure_Percent, PS13_Failure_Percent, GasAnalyser_Failure_Percent, FlowSensor_Failure_Percent, Pressure_Regulator_Failure_Percent, O2Sensor_Failure_Percent, CO2Sensor_Failure_Percent, System_Failure_Percent, Prediction_Result ) VALUES( :Id, :Date, :Time, :Packet1_Last_Index, :PS1_Failure_Percent, :PS2_Failure_Percent, :PS3_Failure_Percent, :PS4_Failure_Percent, :PS5_Failure_Percent, :PS6_Failure_Percent, :PS7_Failure_Percent, :PS8_Failure_Percent, :PS9_Failure_Percent, :PS10_Failure_Percent, :PS11_Failure_Percent, :PS12_Failure_Percent, :PS13_Failure_Percent, :GasAnalyser_Failure_Percent, :FlowSensor_Failure_Percent, :Pressure_Regulator_Failure_Percent, :O2Sensor_Failure_Percent, :CO2Sensor_Failure_Percent, :System_Failure_Percent, :Prediction_Result )" );

    // Warning : Convert the data strings into specific data format as per column type set to column, else error in SQL Query,
    // for e.g if column is 'Date', string will be validated that is if string contains Date actually or not.
    QDate   currentDate   = QDate::currentDate();
    QString formattedDate = currentDate.toString("yyyy-MM-dd");
    QTime   currentTime   = QTime::currentTime();
    QString formattedTime = currentTime.toString("hh:mm:ss");
    QString stringValue   = QString::number(nLastIndex);

    SMquery.bindValue( ":Id"   , (int) nTabRecCount );
    SMquery.bindValue( ":Date" , formattedDate );
    SMquery.bindValue( ":Time" , formattedTime );
    SMquery.bindValue( ":Packet1_Last_Index"  , stringValue );
    SMquery.bindValue( ":PS1_Failure_Percent" , nPS1_Fail  );
    SMquery.bindValue( ":PS2_Failure_Percent" , nPS2_Fail  );
    SMquery.bindValue( ":PS3_Failure_Percent" , nPS3_Fail  );
    SMquery.bindValue( ":PS4_Failure_Percent" , nPS4_Fail  );
    SMquery.bindValue( ":PS5_Failure_Percent" , nPS5_Fail  );
    SMquery.bindValue( ":PS7_Failure_Percent" , nPS7_Fail  );
    SMquery.bindValue( ":PS8_Failure_Percent" , nPS8_Fail  );
    SMquery.bindValue( ":PS9_Failure_Percent" , nPS9_Fail  );
    SMquery.bindValue( ":PS10_Failure_Percent", nPS10_Fail );
    SMquery.bindValue( ":PS11_Failure_Percent", nPS11_Fail );
    SMquery.bindValue( ":PS12_Failure_Percent", nPS12_Fail );
    SMquery.bindValue( ":PS13_Failure_Percent", nPS13_Fail );

    SMquery.bindValue( ":GasAnalyser_Failure_Percent", nGasAnalyser_Fail );
    SMquery.bindValue( ":FlowSensor_Failure_Percent", nFlow_Sensor_Fail );
    SMquery.bindValue( ":Pressure_Regulator_Failure_Percent", nPressure_Regulator_Fail );
    SMquery.bindValue( ":O2Sensor_Failure_Percent", nO2_Sensor_Fail );
    SMquery.bindValue( ":CO2Sensor_Failure_Percent", nCO2_Sensor_Fail );
    SMquery.bindValue( ":System_Failure_Percent", nTotFails );
    SMquery.bindValue( ":Prediction_Result", nMTBF );

    qDebug()<< "\n Ventilator Component Values : "<< nPS1_Fail << "," << nPS2_Fail<< "," << nPS3_Fail<< "," << nPS4_Fail<< "," << nPS5_Fail<< "," << nPS6_Fail<< "," << nPS7_Fail<< "," << nPS8_Fail<< "," << nPS9_Fail<< "," << nPS10_Fail<< "," << nPS11_Fail<< "," << nPS12_Fail<< "," << nPS13_Fail<< "," << nGasAnalyser_Fail<< "," << nFlow_Sensor_Fail<< "," << nPressure_Regulator_Fail << "," << nO2_Sensor_Fail<< "," << nCO2_Sensor_Fail<< "Total Failures :" << nTotFails << ", Hours : " << nMTBF ;
    qDebug()<< "\n";

    if( !SMquery.exec() )
    {
        qDebug() << "Error inserting record !" << SMquery.lastError();
        return;
    }

    // 4] Finally Close the ServiceModed database
    dbServiceMode.close();

    // Return the Results
    QString strValue = QString::number( nPS1_Fail );
    failures.push_back( strValue );
    strValue = QString::number( nPS2_Fail );
    failures.push_back( strValue );
    strValue = QString::number( nPS3_Fail );
    failures.push_back( strValue );
    strValue = QString::number( nPS4_Fail );
    failures.push_back( strValue );
    strValue = QString::number( nPS5_Fail );
    failures.push_back( strValue );
    strValue = QString::number( nPS6_Fail );
    failures.push_back( strValue );
    strValue = QString::number( nPS7_Fail );
    failures.push_back( strValue );
    strValue = QString::number( nPS8_Fail );
    failures.push_back( strValue );
    strValue = QString::number( nPS9_Fail );
    failures.push_back( strValue );
    strValue = QString::number( nPS10_Fail );
    failures.push_back( strValue );
    strValue = QString::number( nPS11_Fail );
    failures.push_back( strValue );
    strValue = QString::number( nPS12_Fail );
    failures.push_back( strValue );
    strValue = QString::number( nPS13_Fail );
    failures.push_back( strValue );
    strValue = QString::number( nGasAnalyser_Fail );
    failures.push_back( strValue );
    strValue = QString::number( nFlow_Sensor_Fail );
    failures.push_back( strValue );
    strValue = QString::number( nPressure_Regulator_Fail );
    failures.push_back( strValue );
    strValue = QString::number( nO2_Sensor_Fail );
    failures.push_back( strValue );
    strValue = QString::number( nCO2_Sensor_Fail );
    failures.push_back( strValue );
}
