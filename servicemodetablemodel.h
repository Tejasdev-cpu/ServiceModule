#ifndef SERVICEMODETABLEMODEL_H
#define SERVICEMODETABLEMODEL_H

#include <QObject>
#include <QAbstractTableModel>
#include <QQmlEngine>

class ServiceModeTableModel : public QAbstractTableModel
{
    Q_OBJECT

    enum TableRoles
    {
         TableDataRole = Qt::UserRole + 1,
    };

public:
    explicit ServiceModeTableModel( QObject *parent = nullptr);

    Q_INVOKABLE int  rowCount(const QModelIndex & = QModelIndex() ) const override;
    Q_INVOKABLE int  columnCount(const QModelIndex & = QModelIndex()) const override;
    Q_INVOKABLE QVariant data(const QModelIndex &index, int role) const override;
    Q_INVOKABLE QVariant headerData(int section, Qt::Orientation orientation, int role) const override;
    Q_INVOKABLE QHash<int, QByteArray> roleNames() const override;

private:
    QVector<QVector<QString>> table;


};

#endif // SERVICEMODETABLEMODEL_H
