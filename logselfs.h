#ifndef LOGSELFS_H
#define LOGSELFS_H

#include <QObject>

class logselfs : public QObject
{
    Q_OBJECT
public:
    explicit logselfs(QObject *parent = nullptr);

signals:
};

#endif // LOGSELFS_H
