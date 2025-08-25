#ifndef CEXCELDATABASE_H
#define CEXCELDATABASE_H

#include <QObject>

#include "enum.h"
#include "IAutoFilterT.h"
#include "IBookT.h"
#include "IConditionalFormatT.h"
#include "IConditionalFormattingT.h"
#include "ICorePropertiesT.h"
#include "IFilterColumnT.h"
#include "IFontT.h"
#include "IFormatT.h"
#include "IFormControlT.h"
#include "IRichStringT.h"
#include "ISheetT.h"
#include "ITableT.h"
#include <QSqlDatabase>
#include <QSqlQuery>
#include <QSqlRecord>
#include <QtSql/QSqlError>
#include <QSettings>

//#include "libxl.h"
#include "setup.h"

#include "C:\\QXlsx\QXlsx\\\header\\xlsxdocument.h"
#include "C:\\QXlsx\\QXlsx\\header\\xlsxworkbook.h"

class CExcelDatabase : public QObject
{
    Q_OBJECT

public:
    explicit CExcelDatabase(QObject *parent = nullptr);

    QStringList getAllDatabasesNames();
    QStringList getDatabaseTableNames( QString szLang , QString szDatabaseName );
    QStringList getTableColumnNames( QString szdbName , QString tableName );

    QString     exportSQLToExcel( QString szLang , QString szServer , int nPort , QString szUser , QString szPassword , const QString &dbName, const QString &tableName , const QString &excelFileName , bool bAuth );
    void        exportSQLToAccess( QString szLang , int nAuth , QString szUser , QString szPassword , const QString &dbName, const QString &tableName , const QString &szAccTableName );

    void        createExcelFromSQLPacket1();
    void        createExcelFromSQLPacket2();

    void        savePacket1( );
    void        savePacket2( );
};

#endif // CEXCELDATABASE_H
