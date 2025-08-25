#include "bomreport.h"


#include "logController.h"

Bomreport::Bomreport(QObject *parent)
    : QAbstractTableModel{parent}
{
    initializeTable();

}



int Bomreport::rowCount(const QModelIndex &) const
{
    if(table.size() == 0)
    {
        return 2;
    }
    return table.size();

}

int Bomreport::columnCount(const QModelIndex &) const
{
    return table.at(0).size();//Columns
}

QVariant Bomreport::data(const QModelIndex &index, int role) const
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

QVariant Bomreport::headerData(int section, Qt::Orientation orientation, int role) const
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
        return "Part No";
    }
    else if (orientation == Qt::Horizontal && section == 2)
    {
        return "Part Description";
    }
    else if (orientation == Qt::Horizontal && section == 3)
    {
        return "Active/Obsolete";
    }
    else if (orientation == Qt::Horizontal && section == 4)
    {
        return "Manufacturer";
    }
    else if (orientation == Qt::Horizontal && section == 5)
    {
        return "Mfg Part No";
    }
    else if (orientation == Qt::Horizontal && section == 6)
    {
        return "Unit Cost";
    }
    else if (orientation == Qt::Horizontal && section == 7)
    {
        return "Quantity";
    }
    else if (orientation == Qt::Horizontal && section == 8)
    {
        return "Total";
    }




    if( orientation == Qt::Vertical )
    {
        return QVariant::fromValue(section + 1) ;
    }

    return QVariant();
}

QHash<int, QByteArray> Bomreport::roleNames() const
{
    QHash<int, QByteArray> roles;
    roles[TableDataRole] = "tabledata";
    //roles[SomeOtherRole] = "someotherrole"; // You can set up multiple mappings if needed

    return roles;
}

void Bomreport::initializeTable()
{
    lstAlarmInfo.clear();
    lstHourLogInfo.clear();

    LogController obj;

    obj.getData(&lstAlarmInfo);

    for(int i = 0; i < lstAlarmInfo.size() ; i++)
    {
        qDebug()<<"header1 is calling";

        // qDebug() << lstAlarmInfo.at(i).m_strDateTime;
        table.append({
            lstAlarmInfo.at(i).m_bom_id,
            lstAlarmInfo.at(i).m_part_no,
            lstAlarmInfo.at(i).m_part_description,
            lstAlarmInfo.at(i).m_active_or_obsolete,
            lstAlarmInfo.at(i).m_manufacturer,
            lstAlarmInfo.at(i).m_manufacturing_part_number,
            lstAlarmInfo.at(i).m_unit_cost,
            lstAlarmInfo.at(i).m_quantity,
            lstAlarmInfo.at(i).m_total
        });
    }

    obj.getSystemBom(&lstHourLogInfo);

    for(int i = 0; i < lstHourLogInfo.size(); i++)
    {
        // qDebug()<< lstHourLogInfo.at(i).m_bom_id<<"one";

        // qDebug() << lstHourLogInfo.at(i).m_strDateTime;
        table.append({
            lstHourLogInfo.at(i).m_bom_id,
            lstHourLogInfo.at(i).m_part_no,
            lstHourLogInfo.at(i).m_part_description,
            lstHourLogInfo.at(i).m_active_or_obsolete,
            lstHourLogInfo.at(i).m_manufacturer,
            lstHourLogInfo.at(i).m_manufacturing_part_number,
            lstHourLogInfo.at(i).m_unit_cost,
            lstHourLogInfo.at(i).m_quantity,
            lstHourLogInfo.at(i).m_total
        });
    }
}

bool Bomreport::setData(const QModelIndex &index, const QVariant &value, int role) const
{
    if (!hasIndex(index.row(), index.column(), index.parent()) || !value.isValid())
        return false;

    logInfo item = lstAlarmInfo[index.row()];
    if( role == TableDataRole )
    {
        item.setBomId(value.toString());
        item.setPartNo(value.toString());
        item.setPartDescription(value.toString());
        item.setActiveOrObsolete(value.toString());
        item.setManufacturer(value.toString());
        item.setManufacturingPartNumber(value.toString());
        item.setUnitCost(value.toString());
        item.setQuantity(value.toString());
        item.setTotal(value.toString());




    }
    else
    {
        return false;
    }

    return true ;
}


void Bomreport::get_display_data()
{
    lstAlarmInfo.clear();
    lstHourLogInfo.clear();

    LogController obj;

    obj.getSystemBom(&lstAlarmInfo);
    // qDebug() << "************************Bomreport::get_display_data()"<< lstAlarmInfo.at(0).m_strEventName;

    for(int i = 0; i < lstAlarmInfo.size(); i++)
    {
        // qDebug() << lstAlarmInfo.at(i).m_strDateTime;
        table.append({
            lstAlarmInfo.at(i).m_bom_id,
            lstAlarmInfo.at(i).m_part_no,
            lstAlarmInfo.at(i).m_part_description,
            lstAlarmInfo.at(i).m_active_or_obsolete,
            lstAlarmInfo.at(i).m_manufacturer,
            lstAlarmInfo.at(i).m_manufacturing_part_number,
            lstAlarmInfo.at(i).m_unit_cost,
            lstAlarmInfo.at(i).m_quantity,
            lstAlarmInfo.at(i).m_total
        });
    }

    QModelIndex topLeft = createIndex(10,0);
    QModelIndex bottomRight = createIndex(rowCount()-1,columnCount()-1);

    emit dataChanged(topLeft, bottomRight, {TableDataRole});
    emit layoutChanged();

    // qDebug() << "************************Bomreport::get_display_data()"<< rowCount();
}

void Bomreport::get_Hourly_display_data()
{
    LogController obj;


    lstAlarmInfo.clear();
    lstHourLogInfo.clear();

    obj.getData(&lstHourLogInfo);

    for(int i = 0; i < lstHourLogInfo.size(); i++)
    {
        qDebug() << lstHourLogInfo.at(i).m_strDate;
        table.append({
            lstHourLogInfo.at(i).m_bom_id,
            lstHourLogInfo.at(i).m_part_no,
            lstHourLogInfo.at(i).m_part_description,
            lstHourLogInfo.at(i).m_active_or_obsolete,
            lstHourLogInfo.at(i).m_manufacturer,
            lstHourLogInfo.at(i).m_manufacturing_part_number,
            lstHourLogInfo.at(i).m_unit_cost,
            lstHourLogInfo.at(i).m_quantity,
            lstHourLogInfo.at(i).m_total
        });

    }

    QModelIndex topLeft = createIndex(10,0);
    QModelIndex bottomRight = createIndex(rowCount()-1,columnCount()-1);

    emit dataChanged(topLeft, bottomRight, {TableDataRole});
    emit layoutChanged();


    // qDebug() << "************************Bomreport::get_Hourly_display_data()"<< bottomRight.data(TableDataRole) << bottomRight;
}


