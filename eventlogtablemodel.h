#ifndef EVENTLOGTABLEMODEL_H
#define EVENTLOGTABLEMODEL_H




#include <QAbstractTableModel>
#include <QObject>
#include <QQmlEngine>

#include "loginfo.h"


class Eventlogtablemodel : public QAbstractTableModel
{
    Q_OBJECT
    QML_ELEMENT

    enum TableRoles
    {
        TableDataRole = Qt::UserRole + 1,
    };

public:
    explicit Eventlogtablemodel(QObject *parent = nullptr);

    Q_INVOKABLE int rowCount(const QModelIndex & = QModelIndex()) const override;
    Q_INVOKABLE int columnCount(const QModelIndex & = QModelIndex()) const override;
    Q_INVOKABLE QVariant data(const QModelIndex &index, int role) const override;
    Q_INVOKABLE bool setData(const QModelIndex &index, const QVariant &value, int role) const;
    Q_INVOKABLE QVariant headerData(int section, Qt::Orientation orientation, int role) const override;
    Q_INVOKABLE QHash<int, QByteArray> roleNames() const override;
    void initializeTable();

public slots:

    Q_INVOKABLE void get_display_data();
    Q_INVOKABLE void get_Hourly_display_data();



private:

    QList<logInfo> lstAlarmInfo;
    QList<logInfo>lstHourLogInfo;
    QVector<QVector<QString>> table;

};

#endif
