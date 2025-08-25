#ifndef EXCELDBTABLEMODEL_H
#define EXCELDBTABLEMODEL_H

#include <QObject>
#include <QAbstractTableModel>
#include <QAbstractItemModel>
#include <QQmlEngine>
#include <QSqlDatabase>
#include <QSqlQuery>
#include <QSettings>

class ExcelDbTableModel : public QAbstractTableModel
{
    Q_OBJECT
    Q_PROPERTY(QStringList databaseNames READ databaseNames WRITE setDatabaseNames NOTIFY databaseNamesChanged FINAL)

    enum TableRoles
    {
        TableDataRole = Qt::UserRole + 1,
        HeadingRole
    };

public:
    explicit ExcelDbTableModel( QObject *parent = nullptr);

    Q_INVOKABLE int         rowCount(const QModelIndex & = QModelIndex() ) const override;
    Q_INVOKABLE int         columnCount(const QModelIndex & = QModelIndex() ) const override;
    Q_INVOKABLE QVariant    data(const QModelIndex &index, int role) const override;
    Q_INVOKABLE QVariant    headerData(int section, Qt::Orientation orientation, int role) const override;
    Q_INVOKABLE QHash<int,  QByteArray> roleNames() const override;


    Q_INVOKABLE QStringList getAllDatabasesNames( QString szLang , QString szServer , QString szPortNo , QString szUser , QString szPassword , bool bAuth );
    Q_INVOKABLE QStringList getDatabaseTableNames( QString szLang , QString szServer , QString szPortNo , QString szDatabaseName , QString szUser , QString szPassword , bool bAuth );
    Q_INVOKABLE QStringList getTableColumnNames( QString szLang , QString szServer , int nPortNo , QString dbName , QString tableName , QString szUser , QString szPasswoerd , bool bAuth );
    Q_INVOKABLE void        getDatabaseSelName( const QString& szDbName );
    Q_INVOKABLE void        getSelTableName( const QString& szTableName );
    Q_INVOKABLE void        loadDataIntoTable( QString szLang , QString szServer , int nPortNo , QString szDatabase , QString szTable , QString szUser , QString szPassword , bool bAuth );
    Q_INVOKABLE QString     exportDatabase(QString szLang, QString szServer, QString szPortNo, QString szUser, QString szPassword, QString szDatabaseName, QString szTableName, QString szExportDbType, QString szNewTableFileName , bool bAuth  );

    // QObject::connect(&this, SIGNAL( &QAbstractTableModel::columnsInserted ), this, SLOT( &ExcelDbTableModel::onColumnsInserted ) );

    QStringList databaseNames() const;
    void setDatabaseNames(const QStringList &newDatabaseNames);

signals:
    void  databaseNamesChanged();
    void  columnsInserted(const QModelIndex &parent, int first, int last);

private:
    QVector<QString> m_Header;
    QVector<QVector<QString>> table;
    QString m_dbSelName , m_dbTableName ;
    QStringList m_databaseNames;

private slots:
    Q_INVOKABLE void onColumnsInserted(const QModelIndex &parent, int first, int last);


};

#endif // EXCELDBTABLEMODEL_H
