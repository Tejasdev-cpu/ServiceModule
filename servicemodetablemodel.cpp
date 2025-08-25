#include "servicemodetablemodel.h"
#include "cprediction.h"


ServiceModeTableModel::ServiceModeTableModel (QObject *parent)
    : QAbstractTableModel{parent}
{
    // Get The Data Of Reliability Prediction From 'Service Mode' database
    CPrediction       objPrediction;
    QVector<QString>  szFailures , szMTBfs ;
    QString           szSysFailure ;

    objPrediction.predict( 1 , 25 , szFailures , szMTBfs , szSysFailure );

    size_t  nSz = szFailures .size();
    qDebug()<<"Size : "<< nSz ;

    QVector<QString> szLineStrings ;

    szLineStrings.push_back( "PS1 (PRESSURE SENSOR 1)" );
    szLineStrings.push_back( "SENSOR" );
    szLineStrings.push_back( szFailures.at(0) );
    szLineStrings.push_back( szMTBfs.at(0) );
    table.append( szLineStrings );

    szLineStrings.clear();
    szLineStrings.push_back( "PS2 (PRESSURE SENSOR 2)" );
    szLineStrings.push_back( "SENSOR" );
    szLineStrings.push_back( szFailures.at(1) );
    szLineStrings.push_back( szMTBfs.at(1) );
    table.append( szLineStrings );

    szLineStrings.clear();
    szLineStrings.push_back( "PS3 (PRESSURE SENSOR 3)" );
    szLineStrings.push_back( "SENSOR" );
    szLineStrings.push_back( szFailures.at(2) );
    szLineStrings.push_back( szMTBfs.at(2) );
    table.append( szLineStrings );

    szLineStrings.clear();
    szLineStrings.push_back( "PS4 (PRESSURE SENSOR 4)" );
    szLineStrings.push_back( "SENSOR" );
    szLineStrings.push_back( szFailures.at(3) );
    szLineStrings.push_back( szMTBfs.at(3) );
    table.append( szLineStrings );

    szLineStrings.clear();
    szLineStrings.push_back( "PS5 (PRESSURE SENSOR 5)" );
    szLineStrings.push_back( "SENSOR" );
    szLineStrings.push_back( szFailures.at(4) );
    szLineStrings.push_back( szMTBfs.at(4) );
    table.append( szLineStrings );

    szLineStrings.clear();
    szLineStrings.push_back( "PS6 (PRESSURE SENSOR 6)" );
    szLineStrings.push_back( "SENSOR" );
    szLineStrings.push_back( szFailures.at(5) );
    szLineStrings.push_back( szMTBfs.at(5) );
    table.append( szLineStrings );

    szLineStrings.clear();
    szLineStrings.push_back( "PS7 (PRESSURE SENSOR 7)" );
    szLineStrings.push_back( "SENSOR" );
    szLineStrings.push_back( szFailures.at(6) );
    szLineStrings.push_back( szMTBfs.at(6) );
    table.append( szLineStrings );

    szLineStrings.clear();
    szLineStrings.push_back( "PS8 (PRESSURE SENSOR 8)" );
    szLineStrings.push_back( "SENSOR" );
    szLineStrings.push_back( szFailures.at(7) );
    szLineStrings.push_back( szMTBfs.at(7) );
    table.append( szLineStrings );

    szLineStrings.clear();
    szLineStrings.push_back( "PS9 (PRESSURE SENSOR 9)" );
    szLineStrings.push_back( "SENSOR" );
    szLineStrings.push_back( szFailures.at(8) );
    szLineStrings.push_back( szMTBfs.at(8) );
    table.append( szLineStrings );

    szLineStrings.clear();
    szLineStrings.push_back( "PS10 (PRESSURE SENSOR 10)" );
    szLineStrings.push_back( "SENSOR" );
    szLineStrings.push_back( szFailures.at(9) );
    szLineStrings.push_back( szMTBfs.at(9) );
    table.append( szLineStrings );

    szLineStrings.clear();
    szLineStrings.push_back( "PS11 (PRESSURE SENSOR 11)" );
    szLineStrings.push_back( "SENSOR" );
    szLineStrings.push_back( szFailures.at(10) );
    szLineStrings.push_back( szMTBfs.at(10) );
    table.append( szLineStrings );

    szLineStrings.clear();
    szLineStrings.push_back( "PS12 (PRESSURE SENSOR 12)" );
    szLineStrings.push_back( "SENSOR" );
    szLineStrings.push_back( szFailures.at(11) );
    szLineStrings.push_back( szMTBfs.at(11) );
    table.append( szLineStrings );

    szLineStrings.clear();
    szLineStrings.push_back( "PS13 (PRESSURE SENSOR 13)" );
    szLineStrings.push_back( "SENSOR" );
    szLineStrings.push_back( szFailures.at(12) );
    szLineStrings.push_back( szMTBfs.at(12) );
    table.append( szLineStrings );

    szLineStrings.clear();
    szLineStrings.push_back( "GAS ANALYSER" );
    szLineStrings.push_back( "GAS ANALYSER" );
    szLineStrings.push_back( szFailures.at(13) );
    szLineStrings.push_back( szMTBfs.at(13) );
    table.append( szLineStrings );

    szLineStrings.clear();
    szLineStrings.push_back( "FLOW SENSOR" );
    szLineStrings.push_back( "SENSOR" );
    szLineStrings.push_back( szFailures.at(14) );
    szLineStrings.push_back( szMTBfs.at(14) );
    table.append( szLineStrings );

    szLineStrings.clear();
    szLineStrings.push_back( "PRESSURE REGULATOR" );
    szLineStrings.push_back( "REGULATOR" );
    szLineStrings.push_back( szFailures.at(15) );
    szLineStrings.push_back( szMTBfs.at(15) );
    table.append( szLineStrings );

    szLineStrings.clear();
    szLineStrings.push_back( "CO2 SENSOR " );
    szLineStrings.push_back( "SENSOR" );
    szLineStrings.push_back( szFailures.at(16) );
    szLineStrings.push_back( szMTBfs.at(16) );
    table.append( szLineStrings );

    szLineStrings.clear();
    szLineStrings.push_back( "O2 SENSOR" );
    szLineStrings.push_back( "SENSOR" );
    szLineStrings.push_back( szFailures.at(17) );
    szLineStrings.push_back( szMTBfs.at(17) );
    table.append( szLineStrings );

    QModelIndex topLeft = createIndex(10,0);
    QModelIndex bottomRight = createIndex( rowCount()-1, columnCount()-1 );

    emit dataChanged( topLeft, bottomRight, {TableDataRole} );
    emit layoutChanged( );
}

int ServiceModeTableModel::rowCount(const QModelIndex &) const
{
    if( table.size() == 0 )
        return 2;

    return table.size();
}

int ServiceModeTableModel::columnCount(const QModelIndex &) const
{
    int nColumns = 10;

    if( table.size() > 0 )
        nColumns = table.at(0).size();// Total Number Of Columns

    return nColumns;
}

QVariant ServiceModeTableModel::data(const QModelIndex &index, int role) const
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

QVariant ServiceModeTableModel::headerData(int section, Qt::Orientation orientation, int role) const
{
    if( role != Qt::DisplayRole )
        return QVariant();

    if( orientation == Qt::Vertical )
    {
        return QVariant::fromValue(section + 1) ;
    }

    if( section == 0 )
    {
        return "VENTILATOR COMPONENT NAME";
    }
    else if ( section == 1 )
    {
        return "COMPONENT TYPE";
    }
    else if ( section == 2 )
    {
        return "FAILURE TIMES";
    }
    else if( section == 3 )
    {
        return "PREDICTION ( LIFESPAN HOURS )";
    }
    else if( section == 4 )
    {
        return "RESULT";
    }

    return QVariant();
}

QHash<int, QByteArray> ServiceModeTableModel::roleNames() const
{
    QHash<int, QByteArray> roles;
    roles[TableDataRole] = "tabledata";

    return roles;
}
