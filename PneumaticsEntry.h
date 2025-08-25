#ifndef PNEUMATICSENTRY_H
#define PNEUMATICSENTRY_H

#include <QObject>
#include <QString>

class PneumaticsEntry : public QObject {
    Q_OBJECT
    Q_PROPERTY(double ps01 READ ps01 CONSTANT)
    Q_PROPERTY(QString color READ color CONSTANT)

public:
    explicit PneumaticsEntry(double ps01Val, QObject *parent = nullptr)
        : QObject(parent), m_ps01(ps01Val) {}

    double ps01() const { return m_ps01; }

    QString color() const {
        return (m_ps01 < 0 || m_ps01 > 10) ? "red" : "green";
    }

private:
    double m_ps01;
};

#endif // PNEUMATICSENTRY_H
