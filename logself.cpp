#include "logself.h"
#include "logController.h"

LogSelf::LogSelf(QObject *parent)
    : QAbstractTableModel{parent}
{
    initializeTable();

}



int LogSelf::rowCount(const QModelIndex &) const
{
    if(table.size() == 0)
    {
        return 2;
    }
    return table.size();//Number of rows
}

int LogSelf::columnCount(const QModelIndex &) const
{
    return table.at(0).size();//Columns
}

QVariant LogSelf::data(const QModelIndex &index, int role) const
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

QVariant LogSelf::headerData(int section, Qt::Orientation orientation, int role) const
{
    if (role != Qt::DisplayRole)
    {
        return QVariant();
    }
    if (orientation == Qt::Horizontal && section == 0)
    {
        return "Id";
    }
    else if (orientation == Qt::Horizontal && section == 1)
    {
        return "Date";
    }
    else  if (orientation == Qt::Horizontal && section == 2)
    {
        return "Time";
    }


    // else if (orientation == Qt::Horizontal && section == 3)
    // {
    //     return "TV";
    // }

    // else if (orientation == Qt::Horizontal && section == 4)
    // {
    //     return "RR";
    // }
    else if (orientation == Qt::Horizontal && section == 3)
    {
        return "I:E";
    }
    else if (orientation == Qt::Horizontal && section == 4)
    {
        return "Res";
    }
    // else if (orientation == Qt::Horizontal && section == 5)
    // {
    //     return "SC";
    // }
    else if (orientation == Qt::Horizontal && section == 5)
    {
        return "BTRY1";
    }
    else if (orientation == Qt::Horizontal && section == 6)
    {
        return "BTRY2";
    }
    else if (orientation == Qt::Horizontal && section == 7)
    {
        return "MCB_Temp";
    }
    else if (orientation == Qt::Horizontal && section == 8)
    {
        return "GAB_Temp";
    }
    else if (orientation == Qt::Horizontal && section == 9)
    {
        return "BBtemp";
    }
    else if (orientation == Qt::Horizontal && section == 10)
    {
        return "PS01";
    }
    else if (orientation == Qt::Horizontal && section == 11)
    {
        return "PS02";
    }
    else if (orientation == Qt::Horizontal && section == 12)
    {
        return "PS03";

    }

    else if (orientation == Qt::Horizontal && section == 13)
    {
        return "PS04";
    }
    else if (orientation == Qt::Horizontal && section == 14)
    {
        return "PS05";
    }
    else if (orientation == Qt::Horizontal && section == 15)
    {
        return "PS06";
    }
    else if (orientation == Qt::Horizontal && section == 16)
    {
        return "PS07";
    }
    else if (orientation == Qt::Horizontal && section == 17)
    {
        return "PS08";
    }
    else if (orientation == Qt::Horizontal && section == 18)
    {
        return "PS09";
    }
    else if (orientation == Qt::Horizontal && section == 19)
    {
        return "PS10";
    }
    else if (orientation == Qt::Horizontal && section == 20)
    {
        return "PS11";
    }
    else if (orientation == Qt::Horizontal && section == 21)
    {
        return "PS12";
    }
    else if (orientation == Qt::Horizontal && section == 22)
    {
        return "PS13";
    }


    if( orientation == Qt::Vertical )
    {
        return QVariant::fromValue(section + 1) ;
    }

    return QVariant();
}

QHash<int, QByteArray> LogSelf::roleNames() const
{
    QHash<int, QByteArray> roles;
    roles[TableDataRole] = "tabledata";
    //roles[SomeOtherRole] = "someotherrole"; // You can set up multiple mappings if needed

    return roles;
}

void LogSelf::initializeTable()
{
    lstAlarmInfo.clear();
    lstHourLogInfo.clear();

    LogController obj;

    obj.getData(&lstAlarmInfo);

    for(int i = 0; i > lstAlarmInfo.size(); i++)
    {
        // qDebug() << lstAlarmInfo.at(i).m_strDateTime;
        table.append({lstAlarmInfo.at(i).m_strId,lstAlarmInfo.at(i).m_strDate,lstAlarmInfo.at(i).m_strTime
            ,lstAlarmInfo.at(i).m_Ie,lstAlarmInfo.at(i).m_Res
            ,lstAlarmInfo.at(i).m_Battery_1,lstAlarmInfo.at(i).m_Battery_2,lstAlarmInfo.at(i).m_Main_Controller_Board_Temperature
            ,lstAlarmInfo.at(i).m_Gas_Analyzer_Board_Temperature,lstAlarmInfo.at(i).m_Battery_Board_Temperature,lstAlarmInfo.at(i).m_PS01, lstAlarmInfo.at(i).m_PS02, lstAlarmInfo.at(i).m_PS03,
            lstAlarmInfo.at(i).m_PS04, lstAlarmInfo.at(i).m_PS05, lstAlarmInfo.at(i).m_PS06,
            lstAlarmInfo.at(i).m_PS07, lstAlarmInfo.at(i).m_PS08, lstAlarmInfo.at(i).m_PS09,
            lstAlarmInfo.at(i).m_PS10, lstAlarmInfo.at(i).m_PS11, lstAlarmInfo.at(i).m_PS12,
            lstAlarmInfo.at(i).m_PS13
        });
    }

    obj.getSystemLogs(&lstHourLogInfo);

    for(int i = 0; i < lstHourLogInfo.size(); i++)
    {
        // qDebug() << lstHourLogInfo.at(i).m_strDateTime;
        table.append({lstHourLogInfo.at(i).m_strId,lstHourLogInfo.at(i).m_strDate,lstHourLogInfo.at(i).m_strTime,lstHourLogInfo.at(i).m_Ie,lstHourLogInfo.at(i).m_Res
            ,lstHourLogInfo.at(i).m_Battery_1,lstHourLogInfo.at(i).m_Battery_2,lstHourLogInfo.at(i).m_Main_Controller_Board_Temperature
            ,lstHourLogInfo.at(i).m_Gas_Analyzer_Board_Temperature,lstHourLogInfo.at(i).m_Battery_Board_Temperature,lstHourLogInfo.at(i).m_PS01, lstHourLogInfo.at(i).m_PS02,
            lstHourLogInfo.at(i).m_PS03, lstHourLogInfo.at(i).m_PS04, lstHourLogInfo.at(i).m_PS05, lstHourLogInfo.at(i).m_PS06, lstHourLogInfo.at(i).m_PS07,
            lstHourLogInfo.at(i).m_PS08, lstHourLogInfo.at(i).m_PS09, lstHourLogInfo.at(i).m_PS10, lstHourLogInfo.at(i).m_PS11, lstHourLogInfo.at(i).m_PS12, lstHourLogInfo.at(i).m_PS13
        });
    }
}

bool LogSelf::setData(const QModelIndex &index, const QVariant &value, int role) const
{
    if (!hasIndex(index.row(), index.column(), index.parent()) || !value.isValid())
        return false;

    logInfo item = lstAlarmInfo[index.row()];
    if( role == TableDataRole )
    {
        item.setId(value.toString());

        item.setDate(value.toString());
        item.setTime(value.toString());

        item.setMinutVolume(value.toString());
        item.setRes(value.toString());
        // item.setSensory_caliration(value.toString());

        item.setBattery_1(value.toString());
        item.setBattery_2(value.toString());
        item.setMain_Controller_Board_Temperature(value.toString());
        item.setGas_Analyzer_Board_Temperature(value.toString());
        item.setBattery_Board_Temperature(value.toString());
        item.setPS01(value.toString());
        item.setPS02(value.toString());
        item.setPS03(value.toString());
        item.setPS04(value.toString());
        item.setPS05(value.toString());
        item.setPS06(value.toString());
        item.setPS07(value.toString());
        item.setPS08(value.toString());
        item.setPS09(value.toString());
        item.setPS10(value.toString());
        item.setPS11(value.toString());
        item.setPS12(value.toString());
        item.setPS13(value.toString());


    }
    else
    {
        return false;
    }

    return true ;
}


void LogSelf::get_display_data()
{
    lstAlarmInfo.clear();
    lstHourLogInfo.clear();

    LogController obj;

    obj.getSystemLogs(&lstAlarmInfo);
    // qDebug() << "************************LogSelf::get_display_data()"<< lstAlarmInfo.at(0).m_strEventName;

    for(int i = 0; i < lstAlarmInfo.size(); i++)
    {
        // qDebug() << lstAlarmInfo.at(i).m_strDateTime;
        table.append({lstAlarmInfo.at(i).m_strId,lstAlarmInfo.at(i).m_strDate,lstAlarmInfo.at(i).m_strTime,lstAlarmInfo.at(i).m_Ie,lstAlarmInfo.at(i).m_Res
                      ,lstAlarmInfo.at(i).m_Battery_1,lstAlarmInfo.at(i).m_Battery_2,lstAlarmInfo.at(i).m_Main_Controller_Board_Temperature
                      ,lstAlarmInfo.at(i).m_Gas_Analyzer_Board_Temperature,lstAlarmInfo.at(i).m_Battery_Board_Temperature,lstAlarmInfo.at(i).m_PS01, lstAlarmInfo.at(i).m_PS02, lstAlarmInfo.at(i).m_PS03,
                      lstAlarmInfo.at(i).m_PS04, lstAlarmInfo.at(i).m_PS05, lstAlarmInfo.at(i).m_PS06,
                      lstAlarmInfo.at(i).m_PS07, lstAlarmInfo.at(i).m_PS08, lstAlarmInfo.at(i).m_PS09,
                      lstAlarmInfo.at(i).m_PS10, lstAlarmInfo.at(i).m_PS11, lstAlarmInfo.at(i).m_PS12,
                      lstAlarmInfo.at(i).m_PS13});
    }

    QModelIndex topLeft = createIndex(10,0);
    QModelIndex bottomRight = createIndex(rowCount()-1,columnCount()-1);

    emit dataChanged(topLeft, bottomRight, {TableDataRole});
    emit layoutChanged();

    // qDebug() << "************************LogSelf::get_display_data()"<< rowCount();
}

void LogSelf::get_Hourly_display_data()
{
    LogController obj;

    lstAlarmInfo.clear();
    lstHourLogInfo.clear();

    obj.getData(&lstHourLogInfo);

    for(int i = 0; i < lstHourLogInfo.size(); i++)
    {
        qDebug() << lstHourLogInfo.at(i).m_strDate;
        table.append({lstHourLogInfo.at(i).m_strId,lstHourLogInfo.at(i).m_strDate,lstHourLogInfo.at(i).m_strTime,lstHourLogInfo.at(i).m_Ie,lstHourLogInfo.at(i).m_Res
                      ,lstHourLogInfo.at(i).m_Battery_1,lstHourLogInfo.at(i).m_Battery_2,lstHourLogInfo.at(i).m_Main_Controller_Board_Temperature
                      ,lstHourLogInfo.at(i).m_Gas_Analyzer_Board_Temperature,lstHourLogInfo.at(i).m_Battery_Board_Temperature,lstHourLogInfo.at(i).m_PS01, lstHourLogInfo.at(i).m_PS02,
                      lstHourLogInfo.at(i).m_PS03, lstHourLogInfo.at(i).m_PS04, lstHourLogInfo.at(i).m_PS05, lstHourLogInfo.at(i).m_PS06, lstHourLogInfo.at(i).m_PS07,
                      lstHourLogInfo.at(i).m_PS08, lstHourLogInfo.at(i).m_PS09, lstHourLogInfo.at(i).m_PS10, lstHourLogInfo.at(i).m_PS11, lstHourLogInfo.at(i).m_PS12, lstHourLogInfo.at(i).m_PS13});
    }


    QModelIndex topLeft = createIndex(10,0);
    QModelIndex bottomRight = createIndex(rowCount()-1,columnCount()-1);

    emit dataChanged(topLeft, bottomRight, {TableDataRole});
    emit layoutChanged();

    // qDebug() << "************************LogSelf::get_Hourly_display_data()"<< bottomRight.data(TableDataRole) << bottomRight;
}


