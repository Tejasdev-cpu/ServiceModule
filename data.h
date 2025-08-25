#ifndef DATA_H
#define DATA_H

#include <QObject>
#include <QSerialPort>
#include <QSerialPortInfo>
#include <QDebug>
#include <QThread>
#include <QSql>
#include<QSqlDatabase>
#include "packet_1.h"
#include "packet_2.h"
#include "loginfo.h"
extern QList<Packet_1> listPacket1s;
extern QList<Packet_2> listPacket2s;


class Data : public QObject
{
    Q_OBJECT
    // Q_PROPERTY(QVariantList dataList READ dataList NOTIFY dataListChanged)
    // Q_PROPERTY(bool ps01Q_PROPERTY(bool ps01OutOfRange READ ps01OutOfRange NOTIFY ps01OutOfRangeChanged)
    // Q_PROPERTY declarations
    Q_PROPERTY(bool pr1OutOfRange READ pr1OutOfRange NOTIFY pr1OutOfRangeChanged)
    Q_PROPERTY(bool pr2OutOfRange READ pr2OutOfRange NOTIFY pr2OutOfRangeChanged)
    Q_PROPERTY(bool pr3OutOfRange READ pr3OutOfRange NOTIFY pr3OutOfRangeChanged)
    Q_PROPERTY(bool pprOutOfRange READ pprOutOfRange NOTIFY pprOutOfRangeChanged)
    Q_PROPERTY(bool co2sOutOfRange READ co2sOutOfRange NOTIFY co2sOutOfRangeChanged)
    Q_PROPERTY(bool o2sOutOfRange READ o2sOutOfRange NOTIFY o2sOutOfRangeChanged)


public:
    explicit Data(QObject *parent = nullptr);
    ~Data();
    QSqlDatabase m_database;

    Q_INVOKABLE void connectToUSB(const QString &readPortName, const QString &writePortName);

    Q_INVOKABLE void writeData(QString sendData);
    Q_INVOKABLE void sendDatatoUsb(QString sendData);
    Q_INVOKABLE void threadFun();
    Q_INVOKABLE void stopBtnPressed();
    Q_INVOKABLE void startThread();
    void detectReadWritePorts();
    void logAllComPorts();
    void insertPacket1(Packet_1 objpacket1);
    void insertPacket2(Packet_2 objpacket2);
    QString getConnectionString();
    void connectToDB();
    void openDB();


    QString readPortName;
    QString writePortName;
    QSerialPort *readPort;
    QSerialPort *writePort;
    QThread  *threadUsbDevice;
    // QThread  *threadUsbDevice_WriteLine;

    Q_INVOKABLE void  processLine(const QByteArray & line);

    // QVariantList dataList() const { return variantList; }
    void LogEntry(const std::string& message);
    void ParseText(const std::string &szText, char chParse, char chLineEnd1, char chLineEnd2, std::vector<std::string> &szParseStrings);
    QVariantList procedurelist();



private slots:
    void readLine();
    void parseSelfTestResponse(QString response);


signals:

    void notify_write_to_USB(QString writeData);
    // void dataListChanged();

    void pr1OutOfRangeChanged();
    void pr2OutOfRangeChanged();
    void pr3OutOfRangeChanged();
    void pprOutOfRangeChanged();
    void co2sOutOfRangeChanged();
    void o2sOutOfRangeChanged();

    void batteryBoardStatus(bool success);

    void flowSensorStatus(bool success);
    void gasAnalyzerStatus(bool success);
    void leakTestStatus(bool success);


    void selfTestStarted();
    void batteryTestPassed();
    void pressureTestPassed();
    void packet2TestPassed();
    void buzzerInstruction();
    void testLungInstruction();

    void closeTubeInstruction();
    void openTubeInstruction();
    void selfTestCompleted();

private:
    std::string m_szTableName1;
    // bool m_ps01OutOfRange = false;
    bool m_psOutOfRange[6];

    bool pr1OutOfRange() const { return m_psOutOfRange[0]; }
    bool pr2OutOfRange() const { return m_psOutOfRange[1]; }
    bool pr3OutOfRange() const { return m_psOutOfRange[2]; }
    bool pprOutOfRange() const { return m_psOutOfRange[3]; }
    bool co2sOutOfRange() const { return m_psOutOfRange[4]; }
    bool o2sOutOfRange() const { return m_psOutOfRange[5]; }

    bool hasFlow = false;
    bool hasGas = false;
    bool hasLeak = false;

    QString latestPacketId;  // Set this when "start" command is sent







};

#endif // DATA_H
