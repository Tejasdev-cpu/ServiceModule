#include "eventlogtablemodel.h"
#include "logController.h"

Eventlogtablemodel::Eventlogtablemodel(QObject *parent)
    : QAbstractTableModel{parent}
{
    initializeTable();

}



int Eventlogtablemodel::rowCount(const QModelIndex &) const
{
    if(table.size() == 0)
    {
        return 2;
    }
    return table.size();
}

int Eventlogtablemodel::columnCount(const QModelIndex &) const
{
    return table.at(0).size();//Columns
}

QVariant Eventlogtablemodel::data(const QModelIndex &index, int role) const
{
    switch (role)
    {
    case TableDataRole:
    {
        return  table.at(index.row()).at(index.column());
    }
    default:
        break;
    }

    return QVariant();
}

QVariant Eventlogtablemodel::headerData(int section, Qt::Orientation orientation, int role) const
{
    if (role != Qt::DisplayRole)
    {
        return QVariant();
    }
    if (orientation == Qt::Horizontal && section == 0)
    {
        return "Id";
    }
    if (orientation == Qt::Horizontal && section == 1)
    {
        return "Date";
    }
    else if (orientation == Qt::Horizontal && section == 2)
    {
        return "Time";
    }
    else if (orientation == Qt::Horizontal && section == 3)
    {
        return "Event Type";
    }
    else if (orientation == Qt::Horizontal && section == 4)
    {
        return "PIP";
    }
    else if (orientation == Qt::Horizontal && section == 5)
    {
        return "PEEP";
    }
    else if (orientation == Qt::Horizontal && section == 6)
    {
        return "FiO2";
    }
    else if (orientation == Qt::Horizontal && section == 7)
    {
        return "TV";
    }
    else if (orientation == Qt::Horizontal && section == 8)
    {
        return "MV";
    }
    else if (orientation == Qt::Horizontal && section == 9)
    {
        return "RR";
    }
    else if (orientation == Qt::Horizontal && section == 10)
    {
        return "I:E";
    }
    else if (orientation == Qt::Horizontal && section == 11)
    {
        return "Res";
    }
    else if (orientation == Qt::Horizontal && section == 12)
    {
        return "Result";
    }



    if( orientation == Qt::Vertical )
    {
        return QVariant::fromValue(section + 1) ;
    }

    return QVariant();
}

QHash<int, QByteArray> Eventlogtablemodel::roleNames() const
{
    QHash<int, QByteArray> roles;
    roles[TableDataRole] = "tabledata";
    //roles[SomeOtherRole] = "someotherrole"; // You can set up multiple mappings if needed

    return roles;
}

void Eventlogtablemodel::initializeTable()
{
    lstAlarmInfo.clear();
    lstHourLogInfo.clear();

    LogController obj;

    obj.getData(&lstAlarmInfo);

    for(int i = 0; i < lstAlarmInfo.size() ; i++)
    {
        // qDebug() << lstAlarmInfo.at(i).m_strDateTime;
        table.append({lstAlarmInfo.at(i).m_strId,lstAlarmInfo.at(i).m_strDate,lstAlarmInfo.at(i).m_strTime,lstAlarmInfo.at(i).m_strEventName,lstAlarmInfo.at(i).m_PIP,
                      lstAlarmInfo.at(i).m_PEEP,lstAlarmInfo.at(i).m_O2,lstAlarmInfo.at(i).m_Tv,lstAlarmInfo.at(i).m_MinV
                      ,lstAlarmInfo.at(i).m_RR,lstAlarmInfo.at(i).m_Ie,lstAlarmInfo.at(i).m_Res,lstAlarmInfo.at(i).m_Result});
    }

    obj.getSystemLogs(&lstHourLogInfo);

    for(int i = 0; i < lstHourLogInfo.size(); i++)
    {
        // qDebug() << lstHourLogInfo.at(i).m_strDateTime;
        table.append({lstHourLogInfo.at(i).m_strId,lstHourLogInfo.at(i).m_strDate,lstHourLogInfo.at(i).m_strTime,lstHourLogInfo.at(i).m_strEventName,lstHourLogInfo.at(i).m_PIP,
                      lstHourLogInfo.at(i).m_PEEP,lstHourLogInfo.at(i).m_O2,lstHourLogInfo.at(i).m_Tv,lstHourLogInfo.at(i).m_MinV
                      ,lstHourLogInfo.at(i).m_RR,lstHourLogInfo.at(i).m_Ie,lstHourLogInfo.at(i).m_Res,lstHourLogInfo.at(i).m_Result});
    }
}

bool Eventlogtablemodel::setData(const QModelIndex &index, const QVariant &value, int role) const
{
    if (!hasIndex(index.row(), index.column(), index.parent()) || !value.isValid())
        return false;

    logInfo item = lstAlarmInfo[index.row()];
    if( role == TableDataRole )
    {
        item.setId(value.toString());

        item.setDate(value.toString());
        item.setTime(value.toString());
        item.setEventName(value.toString());
        item.setPIP(value.toString());
        item.setPEEP(value.toString());
        item.setO2(value.toString());
        item.setTidalVolume(value.toString());
        item.setMinutVolume(value.toString());
        item.setRR(value.toString());
        item.setRes(value.toString());
        item.setResult(value.toString());



    }
    else
    {
        return false;
    }

    return true ;
}


void Eventlogtablemodel::get_display_data()
{
    lstAlarmInfo.clear();
    lstHourLogInfo.clear();

    LogController obj;

    obj.getSystemLogs(&lstAlarmInfo);
    // qDebug() << "************************EventLogTableModel::get_display_data()"<< lstAlarmInfo.at(0).m_strEventName;

    for(int i = 0; i < lstAlarmInfo.size(); i++)
    {
        // qDebug() << lstAlarmInfo.at(i).m_strDateTime;
        table.append({lstAlarmInfo.at(i).m_strId,lstAlarmInfo.at(i).m_strDate,lstAlarmInfo.at(i).m_strTime,lstAlarmInfo.at(i).m_strEventName,lstAlarmInfo.at(i).m_PIP,
                      lstAlarmInfo.at(i).m_PEEP,lstAlarmInfo.at(i).m_O2,lstAlarmInfo.at(i).m_Tv,lstAlarmInfo.at(i).m_MinV
                      ,lstAlarmInfo.at(i).m_RR,lstAlarmInfo.at(i).m_Ie,lstAlarmInfo.at(i).m_Res,lstAlarmInfo.at(i).m_Result});
    }

    QModelIndex topLeft = createIndex(10,0);
    QModelIndex bottomRight = createIndex(rowCount()-1,columnCount()-1);

    emit dataChanged(topLeft, bottomRight, {TableDataRole});
    emit layoutChanged();

    // qDebug() << "************************Eventlogtablemodel::get_display_data()"<< rowCount();
}

void Eventlogtablemodel::get_Hourly_display_data()
{
    LogController obj;


    lstAlarmInfo.clear();
    lstHourLogInfo.clear();

    obj.getData(&lstHourLogInfo);

    for(int i = 0; i < lstHourLogInfo.size(); i++)
    {
        qDebug() << lstHourLogInfo.at(i).m_strDate;
        table.append({lstHourLogInfo.at(i).m_strId,lstHourLogInfo.at(i).m_strDate,lstHourLogInfo.at(i).m_strTime,lstHourLogInfo.at(i).m_strEventName,lstHourLogInfo.at(i).m_PIP,
                      lstHourLogInfo.at(i).m_PEEP,lstHourLogInfo.at(i).m_O2,lstHourLogInfo.at(i).m_Tv,lstHourLogInfo.at(i).m_MinV
                      ,lstHourLogInfo.at(i).m_RR,lstHourLogInfo.at(i).m_Ie,lstHourLogInfo.at(i).m_Res,lstHourLogInfo.at(i).m_Result});
    }


    QModelIndex topLeft = createIndex(10,0);
    QModelIndex bottomRight = createIndex(rowCount()-1,columnCount()-1);

    emit dataChanged(topLeft, bottomRight, {TableDataRole});
    emit layoutChanged();


    // qDebug() << "************************Eventlogtablemodel::get_Hourly_display_data()"<< bottomRight.data(TableDataRole) << bottomRight;
}


