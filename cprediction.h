#ifndef CPREDICTION_H
#define CPREDICTION_H

#include <QObject>
#include <QSqlQuery>

class CPrediction : public QObject
{
    Q_OBJECT

public:
    explicit CPrediction(QObject *parent = nullptr);

    unsigned int getTableRecordsCount( QSqlQuery& sqlQuery , const QString &tableName);

    Q_INVOKABLE  void  predict( int nPatientType , int nAge , QVector<QString>& failures , QVector<QString>& compMTBF , QString& sysPredictResult );



signals:


};

#endif // CPREDICTION_H
