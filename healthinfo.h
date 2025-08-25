#ifndef HEALTHINFO_H
#define HEALTHINFO_H

#include <QObject>

class healthInfo
{

public:
    explicit healthInfo();

    QString m_SubModuleId;
    int     m_healthStatus;
    QString m_errorInfo;


signals:

};

#endif // HEALTHINFO_H
