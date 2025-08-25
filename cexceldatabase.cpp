#include "cexceldatabase.h"
#include <QDebug>
#include "C:/QXlsx/QXlsx/header/xlsxdocument.h"

CExcelDatabase::CExcelDatabase(QObject *parent)
    : QObject{parent}
{


}


// Databases functions
QStringList CExcelDatabase::getAllDatabasesNames( )
{
    QSqlDatabase db = QSqlDatabase::addDatabase("QODBC");
    QString      szConnString = "DRIVER={SQL Server};Server=DESKTOP-GHTQPH1;Database=";
    QStringList  szDbTables ;

    db.setDatabaseName( szConnString.toLatin1() );
    if( !db.open() )
    {
        qDebug() << "CExcelDatabase::getAllDatabasesNames( ) : Failed To Open Database !";
        return szDbTables;
    }

    QSqlQuery    szQuery(db);
    QStringList  szDbNames ;

    szQuery.exec( "SELECT name FROM sys.databases" );

    while( szQuery.next() )
    {
        qDebug()<< "Database Names : "<< szQuery.value(0).toString();
        szDbNames.push_back( szQuery.value(0).toString() );
    }

    db.close();

    return szDbNames ;
}

QStringList CExcelDatabase::getDatabaseTableNames( QString szLang , QString szDatabaseName )
{
    QString      szDriver     = "QODBC" ;
    QString      szConnString = "DRIVER={SQL Server};Server=DESKTOP-GHTQPH1;Database=";

    if( szLang.compare( "PostGreSQL" ) == 0 )
    {
        szDriver     = "QPSQL";
        szConnString = "DRIVER={SQL Server};Server=DESKTOP-GHTQPH1;Database=";
    }

    QSqlDatabase db = QSqlDatabase::addDatabase(szDriver);
    QStringList  szDbTables ;

    szConnString += szDatabaseName ;

    db.setDatabaseName( szConnString.toLatin1() );
    if( !db.open() )
    {
        qDebug() << "\nFailed To Open Database !";
        return szDbTables;
    }

    szDbTables = db.tables();

    return szDbTables ;
}

QString CExcelDatabase::exportSQLToExcel( QString szLang , QString szServer , int nPort , QString szUser , QString szPassword , const QString &dbName, const QString &tableName , const QString &excelFileName , bool bAuth )
{
    QString   szDriver = "QODBC";
    QString   szConnString = "DRIVER={SQL Server};Server=DESKTOP-GHTQPH1;Database=";

    if( szLang.compare( "PostGreSQL") == 0 )
        szDriver = "QPSQL";

    QSqlDatabase db = QSqlDatabase::addDatabase( szDriver );

    if( bAuth == true )
    {
        db.setUserName( szUser );
        db.setPassword( szPassword );
    }
    db.setHostName( szServer );
    db.setPort( nPort );

    if( szLang.compare( "SQL") == 0 )
    {
        szConnString += dbName ;
        db.setDatabaseName( szConnString.toLatin1() );
    }
    else if( szLang.compare( "PostGreSQL") == 0 )
    {
        db.setDatabaseName( dbName );
    }

    if( !db.open() )
    {
        QString szResult = "ExcelDatabase : Error: Unable to connect to database ! ";

        qDebug()<< szResult ;
        return szResult;
    }

    qDebug()<<"ExcelDatabase , Connection String : "<< szConnString ;

    QSqlQuery  Query(db);
    QString    szQueryString = "SELECT * FROM ";

    szQueryString += tableName ;

    qDebug()<<"ExcelDatabase , Query String : "<< szQueryString ;

    if( !Query.exec( szQueryString ) )
    {
        QString szResult = "ExcelDatabase : Error executing query : " ;
        szResult += szQueryString ;
        return szResult ;
    }

    // Create Excel Document class object
    QXlsx::Document xlsx;
    int row = 1;

    // Write header
    for( int i = 0 ; i < Query.record().count();  ++i )
    {
        xlsx.write(row, i + 1, Query.record().fieldName(i));
    }
    ++row;

    // Write data
    while( Query.next() )
    {
        for (int i = 0; i < Query.record().count(); ++i)
        {
            xlsx.write(row, i + 1, Query.value(i));
        }
        ++row;
    }

    QString szResult ;

    if (xlsx.saveAs(excelFileName))
    {
        szResult  = "Database exported to " ;
        szResult += excelFileName ;
        szResult += " Successfully !" ;
        qDebug()<< szResult ;
    }
    else
    {
        qDebug() << "Failed to save Excel file";
        szResult  = "Failed to save Excel file ";
        szResult += excelFileName ;
        qDebug()<< szResult ;
    }

    db.close();

    return szResult ;
}

// Converts SQL database into MS Access
void CExcelDatabase::exportSQLToAccess( QString szLang , int nAuth , QString szUser , QString szPassword , const QString &dbName, const QString &tableName , const QString &szAccTableName )
{
    // 1] Open SQL Database
    QSqlDatabase dbSQL = QSqlDatabase::addDatabase("QODBC");
    QString      szConnString = "DRIVER={SQL Server};Server=DESKTOP-GHTQPH1;Database=";

    szConnString += dbName ;
    dbSQL.setDatabaseName( szConnString.toLatin1() );

    if( !dbSQL.open() )
    {
        qDebug() << "ExcelDatabase : Error: Unable to connect to database !";
        return;
    }

    qDebug() << "ExcelDatabase , Connection String : "<< szConnString ;

    QSqlQuery  sqlQuery(dbSQL);
    QString    szQueryString = "SELECT * FROM ";

    szQueryString += tableName ;

    qDebug()<<"ExcelDatabase , Query String : "<< szQueryString ;

    if( !sqlQuery.exec( szQueryString ) )
    {
        qDebug() << "ExcelDatabase : Error executing query: " ;
        return;
    }

    // Connect to MS Access
    QSqlDatabase  dbAccess = QSqlDatabase::addDatabase("QODBC", "AccessConnection");
    QString       szAccessConnString = "DRIVER={Microsoft Access Driver (*.mdb, *.accdb)};DBQ=";

    szAccessConnString += dbName ;

    dbAccess.setDatabaseName( szAccessConnString.toLatin1() );

    // Open Database if it's already created, No need to create again
    if( !dbAccess.open() )
    {
        // Now Create it newly
        QSqlQuery accDBQuery( dbAccess );
        QString   szAccQueryString = "CREATE DATABASE ";

        szAccQueryString += dbName ;

        if( !accDBQuery.exec( szAccessConnString ) )
        {
            qDebug() << "Failed To Create MS Access Database !" << dbAccess.lastError().text();
            return ;
        }

        // Now Connect To MS Access Database
        if( !dbAccess.open() )
        {
            qDebug() << "Failed to connect MS Access after creation !" << dbAccess.lastError().text();
            return ;
        }
    }

    // Get Table's All Column Names
    QStringList szTableColumns = getDatabaseTableNames( szLang , dbName );
    int nColSz = szTableColumns.size();

    // Transfer Data
    QString szAccQryString ;

    szQueryString  = "SELECT * FROM ";
    szQueryString += tableName ;

    sqlQuery.exec( szQueryString );

    while( sqlQuery.next() )
    {
        QSqlQuery accQuery(dbAccess);

        szAccQryString  = "INSERT INTO " ;
        szAccQryString += szAccQryString ;
        szAccQryString += szAccTableName ;

        // Add Start parenthesis of column names
        szAccQryString += " ( ";

        // Insert Column Names
        for( int i = 0 ; i < nColSz ; i++ )
        {
            szAccQryString += " ( ";
            szAccQryString += szTableColumns.at(i);
            if( i != nColSz-1 )
                szAccQryString += " , ";
        }

        // Add End parenthesis of column names
        szAccQryString += " ) ";

        // Now Insert The Values into string
        szAccQryString += " VALUES ( ";

        for( int i = 0 ; i < nColSz ; i++ )
        {
             szAccQryString += " ? ";
             if( i != nColSz-1 )
                 szAccQryString += " , ";
        }
        szAccQryString += " ) ";

        // Biond the Values to query arguments
        for( int i = 0 ; i < nColSz ; i++ )
             accQuery.bindValue( i , sqlQuery.value(i).toString() );

        // Now run the query
        accQuery.exec( szAccQryString );
    }
    qDebug()<< " MS Access Query String : "<< szAccQryString ;

    dbSQL.close();
    dbAccess.close();
}

/*
// Creates Excel Records From SQL Records
void CExcelDatabase::createExcelFromSQLPacket1()
{
    QXlsx::Document xlsx_p1;
    int  nPacket1Counter = 1 ;

    xlsx_p1.addSheet("Packet1");

    xlsx_p1.write( nPacket1Counter, 1 , "P1");
    xlsx_p1.write( nPacket1Counter, 2 , "Sequence Number");
    xlsx_p1.write( nPacket1Counter, 3 , "Mode");
    xlsx_p1.write( nPacket1Counter, 4 , "Patient Type");
    xlsx_p1.write( nPacket1Counter, 5 , "Flow Rate");
    xlsx_p1.write( nPacket1Counter, 6 , "Measured Volume");
    xlsx_p1.write( nPacket1Counter, 7 , "Peep Valve");
    xlsx_p1.write( nPacket1Counter, 8 , "Patient Mouth Pressure");
    xlsx_p1.write( nPacket1Counter, 9 , "Measured CO2");
    xlsx_p1.write( nPacket1Counter, 10, "Measured O2");
    xlsx_p1.write( nPacket1Counter, 11, "Gas Analyzer Pressure");
    xlsx_p1.write( nPacket1Counter, 12, "Gas Analyser Counter");
    xlsx_p1.write( nPacket1Counter, 13, "Device State");
    xlsx_p1.write( nPacket1Counter, 14, "Breath Count");
    xlsx_p1.write( nPacket1Counter, 15, "Ventilation State");
    xlsx_p1.write( nPacket1Counter, 16, "Ins or Exp Time");
    xlsx_p1.write( nPacket1Counter, 17, "Trigger State");
    xlsx_p1.write( nPacket1Counter, 18, "Error");
    xlsx_p1.write( nPacket1Counter, 19, "CRC");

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
    QSqlQuery query1( dbDatabase );

    query1.prepare( "SELECT * FROM tbl_Packet1" );
    query1.exec();

    // Read all Records may be 1 hour or multiple hours
    while( query1.next() )
    {
        bool bOk = false;

        nPacket1Counter++;

        xlsx_p1.write(nPacket1Counter , 1, query1.value(3).toString());
        xlsx_p1.write(nPacket1Counter , 2, query1.value(4).toDouble(&bOk));
        xlsx_p1.write(nPacket1Counter , 3, query1.value(5).toDouble(&bOk));
        xlsx_p1.write(nPacket1Counter , 4, query1.value(6).toString());
        xlsx_p1.write(nPacket1Counter , 5, query1.value(7).toDouble(&bOk));
        xlsx_p1.write(nPacket1Counter , 6, query1.value(8).toDouble(&bOk));
        xlsx_p1.write(nPacket1Counter , 7, query1.value(9).toDouble(&bOk));
        xlsx_p1.write(nPacket1Counter , 8, query1.value(10).toDouble(&bOk));
        xlsx_p1.write(nPacket1Counter , 9, query1.value(11).toDouble(&bOk));
        xlsx_p1.write(nPacket1Counter , 10, query1.value(12).toDouble(&bOk));
        xlsx_p1.write(nPacket1Counter , 11, query1.value(13).toDouble(&bOk));
        xlsx_p1.write(nPacket1Counter , 12, query1.value(14).toDouble(&bOk));
        xlsx_p1.write(nPacket1Counter , 13, query1.value(15).toDouble(&bOk));
        xlsx_p1.write(nPacket1Counter , 14, query1.value(16).toDouble(&bOk));
        xlsx_p1.write(nPacket1Counter , 15, query1.value(17).toDouble(&bOk));
        xlsx_p1.write(nPacket1Counter , 16, query1.value(18).toDouble(&bOk));
        xlsx_p1.write(nPacket1Counter , 17, query1.value(19).toDouble(&bOk));
        xlsx_p1.write(nPacket1Counter , 18 , query1.value(20).toDouble(&bOk));
        xlsx_p1.write(nPacket1Counter , 19, query1.value(21).toDouble(&bOk));
    }

    //xlsx_p1.save();
    xlsx_p1.saveAs("Packet1.xlsx");

    // Close the database : Otherwise, it remains in RAM like file : Error resource leak
    dbDatabase.close();

    qDebug() <<"In write Excel : Save PAcket1 ";
}

void CExcelDatabase::createExcelFromSQLPacket2()
{
    QXlsx::Document xlsx_p2;
    int  nPacket2Counter = 1 ;

    xlsx_p2.addSheet("Packet2");

    xlsx_p2.write( nPacket2Counter, 1,  "P2");
    xlsx_p2.write( nPacket2Counter, 2,  "Sequence");
    xlsx_p2.write( nPacket2Counter, 3,  "PS01");
    xlsx_p2.write( nPacket2Counter, 4,  "PS02");
    xlsx_p2.write( nPacket2Counter, 5,  "PS03");
    xlsx_p2.write( nPacket2Counter, 6,  "PS04");
    xlsx_p2.write( nPacket2Counter, 7,  "PS05");
    xlsx_p2.write( nPacket2Counter, 8,  "PS06");
    xlsx_p2.write( nPacket2Counter, 9,  "PS07");
    xlsx_p2.write( nPacket2Counter, 10, "PS08");
    xlsx_p2.write( nPacket2Counter, 11, "PS09");
    xlsx_p2.write( nPacket2Counter, 12, "PS10");
    xlsx_p2.write( nPacket2Counter, 13, "Atmospheric Pressure");
    xlsx_p2.write( nPacket2Counter, 14, "Measured Lung Resistance");
    xlsx_p2.write( nPacket2Counter, 15, "Measured Lung Compliance");
    xlsx_p2.write( nPacket2Counter, 16, "Patient Mouth Temp");
    xlsx_p2.write( nPacket2Counter, 17, "Atmosphereic_Tempreature");
    xlsx_p2.write( nPacket2Counter, 18, "Bypass Indicator");
    xlsx_p2.write( nPacket2Counter, 19, "Power Indicator");
    xlsx_p2.write( nPacket2Counter, 20, "Battery Charging Indicator");
    xlsx_p2.write( nPacket2Counter, 21, "Battery 1%");
    xlsx_p2.write( nPacket2Counter, 22, "Battery 2%");
    xlsx_p2.write( nPacket2Counter, 23, "Main Controller Board Tempreature");
    xlsx_p2.write( nPacket2Counter, 24, "Gas Analyzer Temp");
    xlsx_p2.write( nPacket2Counter, 25, "Battery Board Temp");
    xlsx_p2.write( nPacket2Counter, 26, "Alarm Code");
    xlsx_p2.write( nPacket2Counter, 27, "Error Code");
    xlsx_p2.write( nPacket2Counter, 28, "CRC");

    nPacket2Counter++;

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
    QSqlQuery query1( dbDatabase );

    query1.prepare( "SELECT * FROM tbl_Packet2" );
    query1.exec();

    // Read all Records may be 1 hour or multiple hours
    query1.last();

    while( query1.next() )
    {
        bool bOk = false;

        nPacket2Counter++;

        xlsx_p2.write( nPacket2Counter , 1, query1.value(3).toString() );
        xlsx_p2.write( nPacket2Counter , 2, query1.value(4).toDouble(&bOk) );
        xlsx_p2.write( nPacket2Counter , 3, query1.value(5).toDouble(&bOk) );
        xlsx_p2.write( nPacket2Counter , 4, query1.value(6).toString() );
        xlsx_p2.write( nPacket2Counter , 5, query1.value(7).toDouble(&bOk));
        xlsx_p2.write( nPacket2Counter , 6, query1.value(8).toDouble(&bOk));
        xlsx_p2.write( nPacket2Counter , 7, query1.value(9).toDouble(&bOk));
        xlsx_p2.write( nPacket2Counter , 8, query1.value(10).toDouble(&bOk));
        xlsx_p2.write( nPacket2Counter , 9, query1.value(11).toDouble(&bOk));
        xlsx_p2.write( nPacket2Counter , 10, query1.value(12).toDouble(&bOk));
        xlsx_p2.write( nPacket2Counter , 11, query1.value(13).toDouble(&bOk));
        xlsx_p2.write( nPacket2Counter , 12, query1.value(14).toDouble(&bOk));
        xlsx_p2.write( nPacket2Counter , 13, query1.value(15).toDouble(&bOk));
        xlsx_p2.write( nPacket2Counter , 14, query1.value(16).toDouble(&bOk));
        xlsx_p2.write( nPacket2Counter , 15, query1.value(17).toDouble(&bOk));
        xlsx_p2.write( nPacket2Counter , 16, query1.value(18).toDouble(&bOk));
        xlsx_p2.write( nPacket2Counter , 17, query1.value(19).toDouble(&bOk));
        xlsx_p2.write( nPacket2Counter , 18 , query1.value(20).toDouble(&bOk));
        xlsx_p2.write( nPacket2Counter , 19, query1.value(21).toDouble(&bOk));
        xlsx_p2.write( nPacket2Counter , 20, query1.value(13).toDouble(&bOk));
        xlsx_p2.write( nPacket2Counter , 21, query1.value(14).toDouble(&bOk));
        xlsx_p2.write( nPacket2Counter , 22, query1.value(15).toDouble(&bOk));
        xlsx_p2.write( nPacket2Counter , 23, query1.value(16).toDouble(&bOk));
        xlsx_p2.write( nPacket2Counter , 24, query1.value(17).toDouble(&bOk));
        xlsx_p2.write( nPacket2Counter , 25, query1.value(18).toDouble(&bOk));
        xlsx_p2.write( nPacket2Counter , 26, query1.value(19).toDouble(&bOk));
        xlsx_p2.write( nPacket2Counter , 27 , query1.value(20).toDouble(&bOk));
        xlsx_p2.write( nPacket2Counter , 28, query1.value(21).toDouble(&bOk));
    }

    xlsx_p2.saveAs("Packet2.xlsx");

    // Close the database : Otherwise, it remains in RAM like file : Error resource leak
    dbDatabase.close();
}
*/
