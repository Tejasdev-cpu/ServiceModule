#ifndef READDATAFROMDB_H
#define READDATAFROMDB_H

#include<QObject>
#include<QSqlDatabase>
#include<QVariant>


class ReadDataFromDB
{
public:
    QSqlDatabase m_database;
    ReadDataFromDB();

    void connectToDB();
    void openDB();
    void readData();
};

#endif // READDATAFROMDB_H
