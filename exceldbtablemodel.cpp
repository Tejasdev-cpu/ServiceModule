#include "exceldbtablemodel.h"
#include "cexceldatabase.h"
#include <QSql>

ExcelDbTableModel::ExcelDbTableModel (QObject *parent)
    : QAbstractTableModel{parent}
{
    m_databaseNames = getAllDatabasesNames( "SQL" , "DESKTOP-GHTQPH1" , "1433" , "" , "" , false );

    QVector<QString> szLineStrings ;

    szLineStrings.push_back( "" );
    szLineStrings.push_back( "" );
    szLineStrings.push_back( "" );
    szLineStrings.push_back( "" );

    table.append( szLineStrings );

    szLineStrings.clear();
    szLineStrings.push_back( "" );
    szLineStrings.push_back( "" );
    szLineStrings.push_back( "" );
    szLineStrings.push_back( "" );

    table.append( szLineStrings );

    szLineStrings.clear();
    szLineStrings.push_back( "" );
    szLineStrings.push_back( "" );
    szLineStrings.push_back( "" );
    szLineStrings.push_back( "" );

    table.append( szLineStrings );

    szLineStrings.clear();
    szLineStrings.push_back( "" );
    szLineStrings.push_back( "" );
    szLineStrings.push_back( "" );
    szLineStrings.push_back( "" );

    table.append( szLineStrings );

    QModelIndex topLeft = createIndex(10,0);
    QModelIndex bottomRight = createIndex( rowCount()-1, columnCount()-1 );

    emit dataChanged( topLeft, bottomRight, {TableDataRole} );
    emit layoutChanged( );
}

int ExcelDbTableModel::rowCount(const QModelIndex &) const
{
    if( table.size() == 0 )
        return 2;

    return table.size();
}

int ExcelDbTableModel::columnCount(const QModelIndex &) const
{
    int nColumns = table.at(0).size();// Total Number Of Columns

    return nColumns;
}

QVariant ExcelDbTableModel::data(const QModelIndex &index, int role) const
{
    switch (role)
    {
    case TableDataRole:
    {
        return table.at(index.row()).at(index.column());
    }
    default:
        break;
    }

    return QVariant();
}

QVariant ExcelDbTableModel::headerData(int section, Qt::Orientation orientation, int role) const
{
    if( role != Qt::DisplayRole )
        return QVariant();

    if( orientation == Qt::Horizontal )
    {
        switch (section)
        {
        case 0: return QString("");
        case 1: return QString("");
        case 2: return QString("");
        case 3: return QString("");
        case 4: return QString("");
        default: return QVariant();
        }
    }

    return QVariant();
}

QHash<int, QByteArray> ExcelDbTableModel::roleNames() const
{
    QHash<int, QByteArray> roles;

    roles[TableDataRole] = "tabledata";
    roles[HeadingRole]   = "headerdata";

    return roles;
}

/* ______________________________________________ Database Functions ______________________________________________________ */
QStringList ExcelDbTableModel::getAllDatabasesNames( QString szLang , QString szServer , QString szPortNo , QString szUser , QString szPassword , bool bAuth )
{
    // Add and configure the connection
    QStringList  szdbTables ;

    if( bAuth == true )
    {
        if( szUser.isEmpty() || szPassword.isEmpty() )
        {
            qDebug()<<"For Database Server Authentication, user credentials must not be empty !";
            return szdbTables ;
        }
    }

    QSqlDatabase db ;
    QString      szDriver      = "QODBC";
    QString      szQryString   = "SELECT * FROM sys.databases";
    QString      szDbName = "" ;
    bool         bOk = false ;
    int          nPortNo  = szPortNo.toInt( &bOk );

    if( szLang.compare( "PostGreSQL") == 0 )
        szDriver = "QPSQL";

    db = QSqlDatabase::addDatabase( szDriver );   // "my_connection" );

    if( szLang.compare( "SQL") == 0 )
    {
        QString  szConnString  = "DRIVER={SQL Server};Server=DESKTOP-GHTQPH1;Database=";

        szConnString += szDbName ;
        db.setDatabaseName( szConnString.toLatin1() );
    }
    else if( szLang.compare( "PostGreSQL") == 0 )
    {
        szQryString = "SELECT datname FROM pg_database WHERE datistemplate = false;";

        db.setHostName( szServer );                   // Local machine ip    = "127.0.0.1"
        db.setPort( nPortNo );                        // Default port number = 5432
        db.setDatabaseName( "postgres" );    //  Default db = "postgres"
    }

    qDebug()<< "ExcelDbTableModel :: getAllDatabasesNames() : Driver   : "<< szDriver ;
    qDebug()<< "ExcelDbTableModel :: getAllDatabasesNames() : Server   : "<< szServer ;
    qDebug()<< "ExcelDbTableModel :: getAllDatabasesNames() : Database : "<< szDbName ;
    qDebug()<< "ExcelDbTableModel :: getAllDatabasesNames() : Port No  : "<< nPortNo  ;

    if( bAuth == true )
    {
        db.setUserName( szUser );
        db.setPassword( szPassword );
    }

    if( !db.open() )
    {
        qWarning() << " ExcelDbTableModel::getAllDatabasesNames() : Failed to open database ! Error : "<< db.lastError().text();
        return szdbTables;
    }

    // Now run Query
    QSqlQuery qrQuery(db);

    qrQuery.exec( szQryString );
    while( qrQuery.next() )
    {
        qDebug()<< "ExcelDbTableModel::getAllDatabasesNames( QString szLang ) : Database Names : "<< qrQuery.value(0).toString();
        szdbTables.push_back( qrQuery.value(0).toString() );
    }

    db.close();

    return szdbTables ;
}

QStringList ExcelDbTableModel::getDatabaseTableNames( QString szLang , QString szServer , QString szPortNo , QString szDatabaseName , QString szUser , QString szPassword , bool bAuth )
{
    QString      szDriver = "QODBC";
    QString      szConnString = "DRIVER={SQL Server};Server=DESKTOP-GHTQPH1;Database=";

    // For Specific Language
    if( szLang.compare( "PostGreSQL" ) == 0 )
    {
        szDriver     = "QPSQL";
        szConnString = "DRIVER={PostGreSQL Server};Server=localhost;Database=";
    }

    QSqlDatabase db = QSqlDatabase::addDatabase( szDriver );
    QStringList  szDbTables ;
    bool         bOk = false ;
    int          nPortNo = szPortNo.toInt( &bOk );

    if( szLang.compare( "SQL") == 0 )
    {
        szConnString += szDatabaseName ;
        db.setDatabaseName( szConnString.toLatin1() );
    }
    else if( szLang.compare( "PostGreSQL" ) == 0 )
    {
        db.setHostName( szServer );
        db.setDatabaseName( szDatabaseName );
        db.setPassword("postgresql");
        db.setPort( nPortNo );
    }

    // If Login Required : If Server Authentication
    if( bAuth == true )
    {
        db.setUserName( szUser );
        db.setPassword( szPassword );
    }

    // Now Open The Database
    if( !db.open() )
    {
        qDebug() << "\nExcelDbTableModel::getDatabaseTableNames() : Failed To Open Database !";
        return szDbTables;
    }

    szDbTables = db.tables();
    db.close();

    return szDbTables ;
}

QStringList ExcelDbTableModel::getTableColumnNames( QString szLang , QString szServer , int nPortNo , QString dbName , QString tableName , QString szUser , QString szPasswoerd , bool bAuth )
{
    QString      szDriver     = "QODBC";
    QString      szConnString = "DRIVER={SQL Server};Server=DESKTOP-GHTQPH1;Database=" ;

    // For Specific Language
    if( szLang.compare( "PostGreSQL" ) == 0 )
    {
        szDriver     = "QPSQL";
        szConnString = "DRIVER={PostGreSQL Server};Server=localhost;Database=";
    }

    QSqlDatabase db = QSqlDatabase::addDatabase( szDriver );
    QStringList  szColNames ;

    // Database Setups
    szConnString += dbName ;
    db.setDatabaseName( szConnString.toLatin1() );

    // If Server Authentiation required
    if( bAuth == true )
    {
        db.setUserName( szUser );
        db.setPassword( szPasswoerd );
    }

    if( !db.open() )
    {
        qDebug() << "ExcelDbTableModel : :getTableColumnNames( ): Error: Unable to connect to database!";
        return szColNames ;
    }

    qDebug()<<"ExcelDbTableModel : : getTableColumnNames( ) : Connection String : "<< szConnString ;

    QSqlQuery  Query(db);
    QString    szQueryString = "SELECT * FROM ";

    szQueryString += tableName ;

    qDebug()<<"ExcelDbTableModel : :getTableColumnNames( ): table name : "<< tableName ;

    if( !Query.exec( szQueryString ) )
    {
        qDebug() << "ExcelDbTableModel : :getTableColumnNames( ): Error executing query: " ;
        db.close();
        return szColNames ;
    }

    // Get Column Names
    for( int i = 0; i < Query.record().count(); ++i )
         szColNames.append( Query.record().fieldName(i) );

    return szColNames ;
}

void ExcelDbTableModel::getDatabaseSelName( const QString& szDbName )
{
    m_dbSelName = szDbName ;

    qDebug()<<"DB NAME :"<< szDbName ;

    // Get All Table Names Of That Database

}

void ExcelDbTableModel::getSelTableName( const QString& szTableName )
{
    m_dbTableName = szTableName ;

    qDebug()<<"Table Name :"<< szTableName ;
}

// Loads table database into in table : Returns operation result string


// Database members : sending into qml
QStringList ExcelDbTableModel::databaseNames() const
{
    return m_databaseNames;
}

void ExcelDbTableModel::setDatabaseNames(const QStringList &newDatabaseNames)
{
    if (m_databaseNames == newDatabaseNames)
        return;

    m_databaseNames = newDatabaseNames;
    emit databaseNamesChanged();
}

void ExcelDbTableModel::onColumnsInserted(const QModelIndex &parent, int first, int last )
{
    // Delete all columns in table
    removeColumns( 0, columnCount() );

    qDebug()<<"After Remove Columns : Table Column Size : "<< columnCount();

    // Get Table Column names
    QString szDatabaseName = "ServiceMode";
    QStringList szColumns  = getTableColumnNames( "SQL" , "" , 5432 , szDatabaseName , "Reliability_Prediction" , "" , "" , false );
    int nColSz = szColumns.size();
    qDebug()<<"SEL Table Column Size : "<< nColSz ;

    // Now Insert Columns newly into table
    for( int i = 0 ; i < nColSz; i++ )
    {
        insertColumn( i );
        setHeaderData( i , Qt::Horizontal , szColumns.at(i) );
    }

    qDebug()<<"After Insert : Table Column Size : "<< columnCount();
    qDebug()<<"Database Selection : "<< szDatabaseName <<" , Table : "<< szDatabaseName;
    qDebug()<<"Inserted New Columns";

    qDebug() << "Columns inserted from" << first << "to" << last << "under parent" << parent;
}

// Databases functions
void ExcelDbTableModel::loadDataIntoTable( QString szLang , QString szServer , int nPortNo , QString szDatabase , QString szTable , QString szUser , QString szPassword , bool bAuth )
{
    // 1] Clear All Table
    // Delete all columns in table
    removeColumns( 0, columnCount() );

    qDebug()<<"loadTableData() : After Remove Columns :Table Column Size : "<< columnCount();

    // Get Table Column names
    QStringList szColumns = getTableColumnNames( szLang , szServer , nPortNo , szDatabase , szTable , szUser , szPassword , bAuth );
    int nColSz = szColumns.size();

    // Now Insert Columns newly into table
    for( int i = 0 ; i < nColSz; i++ )
    {
        insertColumn( i );
        setHeaderData( i , Qt::Horizontal , szColumns.at(i) );
    }

    // 2] Load SQL Database Table Data Contents
    QSqlDatabase     db = QSqlDatabase::addDatabase("QODBC");
    QString          szConnString = "DRIVER={SQL Server};Server=DESKTOP-GHTQPH1;Database=";
    QVector<QString> szRecord ;

    szConnString += szDatabase ;

    db.setDatabaseName( szConnString.toLatin1() );
    if( !db.open() )
    {
        qDebug() << "\nFailed To Open Database !";
        return ;
    }

    table.clear();

    QSqlQuery   szQuery(db);
    QString     szQueryString = "SELECT * FROM ";

    szQueryString += szTable ;
    szQuery.exec( szQueryString );

    while( szQuery.next() )
    {
        szRecord.clear();
        for( int i = 0 ; i < szQuery.record().count(); i++ )
            szRecord.append( szQuery.value(i).toString() );

        table.append( szRecord );
    }

    db.close();

    const QModelIndex &parent = QModelIndex();
    emit  columnsInserted( parent , 0, nColSz-1 );
    emit  layoutChanged( );
}

QString ExcelDbTableModel::exportDatabase(QString szLang, QString szServer, QString szPortNo, QString szUser, QString szPassword, QString szDatabaseName, QString szTableName, QString szExportDbType, QString szNewTableFileName , bool bAuth  )
{
    QString szNewDbFile = szNewTableFileName ;
    QString szMessage ;
    bool    bExcel = false;

    qDebug()<< "ExcelDbTableModel::exportDatabase() : DB Name : "<< szDatabaseName ;

    if( szExportDbType == "MS EXCEL" )
    {
        szNewDbFile += ".xlsx";
        bExcel = true ;
    }
    else if( szExportDbType == "MS ACCESS 2003")
        szNewDbFile += ".mdb";
    else if( szExportDbType == "MS ACCESS 2007")
        szNewDbFile += ".accdb";
    else if( szExportDbType == "XML")
        szNewDbFile += ".xml";
    else if( szExportDbType == "JASON")
        szNewDbFile += ".json";
    else if( szExportDbType == "CSV")
        szNewDbFile += ".csv";

    CExcelDatabase xl;
    bool bOk = false ;
    int  nPortNum = szPortNo.toInt( &bOk );

    if( bExcel == true )
        szMessage = xl.exportSQLToExcel( szLang , szServer , nPortNum , szUser , szPassword , szDatabaseName , szTableName ,  szNewDbFile , bAuth );

    qDebug()<<"Message : "<< szMessage ;

    return szMessage ;
}
