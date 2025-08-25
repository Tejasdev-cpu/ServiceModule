
 #include "data.h"
#include <QCoreApplication>
#include <QDebug>
#include <QVariant>
#include <QFile>
#include <QProcess>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QSqlQuery>
#include <QSqlError>
#include <QDateTime>
#include "databasemanager.h"
#include "loginfo.h"
#include <QSettings>


extern QList<QList<QVariant>> datalist;
extern logInfo currentLogInfo;

QString uniqueId="";
QDateTime date1;


bool bStopBtnPressed = false;
bool DeviceConnected = true;
bool startStatus=false;
bool isSelfStartTest=true;


Data::Data(QObject *parent)
    : QObject(parent),
    readPort(new QSerialPort(this)),
    writePort(new QSerialPort(this)),
    threadUsbDevice(new QThread(this))
{
    for (int i = 0; i < 6; ++i) {
        m_psOutOfRange[i] = false;
    }
    connect(threadUsbDevice, &QThread::started, this, &Data::threadFun);
    threadUsbDevice->start();

    connect(this, &Data::notify_write_to_USB, this, &Data::writeData);
    connectToDB();
    openDB();

}

Data::~Data() {
    stopBtnPressed();
    if (threadUsbDevice->isRunning()) {
        threadUsbDevice->quit();
        threadUsbDevice->wait();
    }
    delete threadUsbDevice;

    if (readPort) {
        if (readPort->isOpen())
            readPort->close();
        // delete readPort;
    }

    if (writePort) {
        if (writePort->isOpen())
            writePort->close();
        // delete writePort;
    }
}

void Data::startThread()
{
    if (!threadUsbDevice->isRunning()) {
        threadUsbDevice->start();
    } else {
        qDebug() << "Thread is already running.";

    }
}

void Data::insertPacket1(Packet_1 objpacket1)
{
    QSqlQuery query(m_database);

    query.prepare("SELECT sp_insertPacket1_new("
                  ":ProcedureId, "
                  ":P1, "
                  ":Sequence_Number, "
                  ":Mode, "
                  ":Patient_Type, "
                  ":FLow_Rate, "
                  ":Measured_Volume, "
                  ":PS11, "
                  ":PS12, "
                  ":Measured_CO2, "
                  ":Measured_O2, "
                  ":Measured_PS13, "
                  ":Gas_Analyzer_Pressure, "
                  ":Device_State, "
                  ":Beath_Count, "
                  ":Ventilation_State, "
                  ":Ins_or_Exp_Time, "
                  ":Trigger_State, "
                  ":Error, "
                  ":CRC "
                  ")");

    query.bindValue(":ProcedureId", uniqueId);
    query.bindValue(":P1", objpacket1.P1);
    query.bindValue(":Sequence_Number", objpacket1.Sequence_Number);
    query.bindValue(":Mode", objpacket1.Mode);
    query.bindValue(":Patient_Type", objpacket1.Patient_Type);
    query.bindValue(":FLow_Rate", objpacket1.FLow_Rate);
    query.bindValue(":Measured_Volume", objpacket1.Measured_Volume);
    query.bindValue(":PS11", objpacket1.PS11);
    query.bindValue(":PS12", objpacket1.PS12);
    query.bindValue(":Measured_CO2", objpacket1.Measured_CO2);
    query.bindValue(":Measured_O2", objpacket1.Measured_O2);
    query.bindValue(":Measured_PS13", objpacket1.Measured_PS13);
    query.bindValue(":Gas_Analyzer_Pressure", objpacket1.Gas_Analyzer_Pressure);
    query.bindValue(":Device_State", objpacket1.Device_State);
    query.bindValue(":Beath_Count", objpacket1.Breath_Count);
    query.bindValue(":Ventilation_State", objpacket1.Ventilation_State);
    query.bindValue(":Ins_or_Exp_Time", objpacket1.Ins_or_Exp_Time);
    query.bindValue(":Trigger_State", objpacket1.Trigger_State);
    query.bindValue(":Error", objpacket1.Error);
    query.bindValue(":CRC", objpacket1.CRC);




    QStringList values = {
        objpacket1.Measured_CO2, objpacket1.Measured_O2,objpacket1.FLow_Rate
    };

    bool ok;
    bool changed = false;

    for (int i = 0; i < 2; ++i) {
        double value = values[i].toDouble(&ok);
        bool outOfRange = false;

        if (ok) {
            outOfRange = ((value < 0.0) || (value > 1.0));
        }

        int index = i + 4;

        if (m_psOutOfRange[index] != outOfRange) {
            m_psOutOfRange[index] = outOfRange;

            switch (index) {
            case 4: emit co2sOutOfRangeChanged(); break;
            case 5: emit o2sOutOfRangeChanged(); break;
            }
        }
    }

    if(query.exec())
    {
        // qDebug() <<"Inserted Successfully packet1"<<endl;
    }
    else
    {
        qDebug()<<"Failed to Insert"<<query.lastError()<<endl;
    }
}


void Data::insertPacket2(Packet_2 objpacket2) {
    QSqlQuery query(m_database);
    query.prepare("SELECT sp_insertPacket2_new("
                  ":ProcedureId, "
                  ":P2, "
                  ":Sequence_Number, "
                  ":PS01, "
                  ":PS02, "
                  ":PS03, "
                  ":PS04, "
                  ":PS05, "
                  ":PS06, "
                  ":PS07, "
                  ":PS08, "
                  ":PS09, "
                  ":PS10, "
                  ":Atmosphereic_Pressure, "
                  ":Measured_LungResistance, "
                  ":Measured_Lung_Compilance, "
                  ":Patient_Mouth_temp, "
                  ":Bypass_indicator, "
                  ":Power_indicator, "
                  ":Battery_Charging_Indicator, "
                  ":Battery1, "
                  ":Battery2, "
                  ":Main_Controller_Board_Temperature, "
                  ":Gas_Analyzer_Board_Temperature, "
                  ":Battery_Board_Temperature, "
                  ":Sec, "
                  ":Alarm, "
                  ":Error, "
                  ":CRC)");

    query.bindValue(":ProcedureId", uniqueId);
    query.bindValue(":P2", objpacket2.P2);
    query.bindValue(":Sequence_Number", objpacket2.Sequence_Number);
    query.bindValue(":PS01", objpacket2.PS01);
    query.bindValue(":PS02", objpacket2.PS02);
    query.bindValue(":PS03", objpacket2.PS03);
    query.bindValue(":PS04", objpacket2.PS04);
    query.bindValue(":PS05", objpacket2.PS05);
    query.bindValue(":PS06", objpacket2.PS06);
    query.bindValue(":PS07", objpacket2.PS07);
    query.bindValue(":PS08", objpacket2.PS08);
    query.bindValue(":PS09", objpacket2.PS09);
    query.bindValue(":PS10", objpacket2.PS10);
    query.bindValue(":Atmosphereic_Pressure", objpacket2.Atmosphereic_Pressure);
    query.bindValue(":Measured_LungResistance", objpacket2.Measured_LungResistance);
    query.bindValue(":Measured_Lung_Compilance", objpacket2.Measured_Lung_Compilance);
    query.bindValue(":Patient_Mouth_temp", objpacket2.Patient_Mouth_temp);
    query.bindValue(":Bypass_indicator", objpacket2.Bypass_indicator);
    query.bindValue(":Power_indicator", objpacket2.Power_indicator);
    query.bindValue(":Battery_Charging_Indicator", objpacket2.Battery_Charging_Indicator);
    query.bindValue(":Battery1", objpacket2.Battery1);
    query.bindValue(":Battery2", objpacket2.Battery2);
    query.bindValue(":Main_Controller_Board_Temperature", objpacket2.Main_Controller_Board_Temperature);
    query.bindValue(":Gas_Analyzer_Board_Temperature", objpacket2.Gas_Analyzer_Board_Temperature);
    query.bindValue(":Battery_Board_Temperature", objpacket2.Battery_Board_Temperature);
    query.bindValue(":Sec", objpacket2.Sec);
    query.bindValue(":Alarm", objpacket2.Alarm);
    query.bindValue(":Error", objpacket2.Error);
    query.bindValue(":CRC", objpacket2.CRC);

    QStringList values = {
         objpacket2.PS02, objpacket2.PS03, objpacket2.PS04,
        objpacket2.PS05,  objpacket2.PS07, objpacket2.PS08,

    };

    bool ok;
    bool changed = false;

    for (int i = 0; i < 3; ++i) {
        double value = values[i].toDouble(&ok);
        if (!ok) continue;

        bool outOfRange = ((value < 0.0) || (value > 0.5));

        if (m_psOutOfRange[i] != outOfRange) {
            m_psOutOfRange[i] = outOfRange;

            switch (i) {
            case 0: emit pr1OutOfRangeChanged(); break;
            case 1: emit pr2OutOfRangeChanged(); break;
            case 2: emit pr3OutOfRangeChanged(); break;
            }
        }
    }

    // --- PPR: PS07 and PS08 ---
    double ps07 = objpacket2.PS07.toDouble(&ok);
    bool ps07Out = ok && ((ps07 < 0.0) || (ps07 > 100.0));

    double ps08 = objpacket2.PS08.toDouble(&ok);
    bool ps08Out = ok && ((ps08 < 0.0) || (ps08 > 100.0));

    bool combinedPprOut = ps07Out && ps08Out;

    if (m_psOutOfRange[3] != combinedPprOut) {
        m_psOutOfRange[3] = combinedPprOut;
        emit pprOutOfRangeChanged();
    }
    if (query.exec()) {
        // qDebug() << "Inserted Successfully packet2";
    } else {
        qDebug() << "Failed to Insert" << query.lastError();
    }
}


void Data::threadFun()
{
    // qDebug() << "Thread started. Scanning for USB ports...";

    detectReadWritePorts();

    if (!readPortName.isEmpty() && !writePortName.isEmpty()) {
        connectToUSB(readPortName, writePortName);
    } else {
        qDebug() << "Error: Could not find required USB ports.";
        DeviceConnected = false;
    }
}


void Data::stopBtnPressed()
{
    bStopBtnPressed = true;

    sendDatatoUsb("stop");
    qDebug() << "Stop button pressed. Exiting loop...";

    if (threadUsbDevice->isRunning()) {
        threadUsbDevice->quit();
        threadUsbDevice->wait();
    }
    qDebug() << "Thread stopped safely.";
}

void Data::connectToUSB(const QString &readPortName, const QString &writePortName) {
    if (!readPort || !writePort) {
        qDebug() << "Ports are not initialized.";
        DeviceConnected = false;
        return;
    }

    // Read Port
    readPort->setPortName(readPortName);
    if (!readPort->open(QIODevice::ReadOnly)) {
        qDebug() << "Failed to open read port:" << readPort->errorString();
        DeviceConnected = false;
    } else {
        if (!readPort->setBaudRate(1500000) ||
            !readPort->setDataBits(QSerialPort::Data8) ||
            !readPort->setParity(QSerialPort::NoParity) ||
            !readPort->setStopBits(QSerialPort::OneStop) ||
            !readPort->setFlowControl(QSerialPort::NoFlowControl)) {
            qDebug() << "Failed to configure read port:" << readPort->errorString();
            DeviceConnected = false;
        } else {
            // qDebug() << "Connected to read port:" << readPort->portName();
            connect(readPort, &QSerialPort::readyRead, this, &Data::readLine, Qt::QueuedConnection);
            if (DeviceConnected) {
                DeviceConnected = true;
            }
        }
    }

    // Write Port
    writePort->setPortName(writePortName);
    if (!writePort->open(QIODevice::WriteOnly)) {
        qDebug() << "Failed to open write port:" << writePort->errorString();
        DeviceConnected = false;
    } else {
        if (!writePort->setBaudRate(1500000) ||
            !writePort->setDataBits(QSerialPort::Data8) ||
            !writePort->setParity(QSerialPort::NoParity) ||
            !writePort->setStopBits(QSerialPort::OneStop) ||
            !writePort->setFlowControl(QSerialPort::NoFlowControl)) {
            qDebug() << "Failed to configure write port:" << writePort->errorString();
            DeviceConnected = false;
        } else {
            // qDebug() << "Connected to write port:" << writePort->portName();
            if (DeviceConnected) {
                DeviceConnected = true;
            }
        }
    }
}

void Data::writeData(QString data)
{
    if (writePort) {
        QMetaObject::invokeMethod(writePort, [=]() {
            if (writePort->isOpen()) {
                qDebug() << "Writing data:" << data;
                // writePort->write(data.toUtf8());


                qint64 bytesWritten = writePort->write(data.toUtf8());
                if (bytesWritten == -1) {
                    qDebug() << "Write failed:" << writePort->errorString();
                } else {
                    qDebug() << "Bytes written:" << bytesWritten;
                }

            } else {
                qDebug() << "Write port is not open.";
            }
        }, Qt::QueuedConnection);
    }
}

void Data::readLine()
{
    while (readPort->canReadLine())
    {
        processLine(readPort->readLine());
    }
}

// void Data::processLine(const QByteArray &line)
// {
//     QStringList recordStrings = QString::fromUtf8(line).trimmed().split('$');
//     // qDebug()<<"Line:"<<line;
//     QVariantList variantList;

//     for (const QString &field : recordStrings) {
//         variantList.append(QVariant(field.trimmed()));
//     }

//     datalist.append(variantList);
//     // for(int i=0;i<variantList.size();i++){
//     // qDebug()<<i <<variantList[i];
//     // }

// }

void Data::processLine(const QByteArray &line)
{
    QString rawLine = QString::fromUtf8(line).trimmed();
     qDebug() << "Raw Line:" << rawLine;

    if (rawLine.startsWith("ST$")) {
        parseSelfTestResponse(rawLine);
        return;
    }

    if (!rawLine.contains('$')) {

        // Optional: emit signals here
        if (rawLine == "Self-Test Started") {
            emit selfTestStarted();
        } else if (rawLine == "Close tube") {
            emit closeTubeInstruction();
        } else if (rawLine == "Open tube") {
            emit openTubeInstruction();}
        else if (rawLine == "Buzzer") {
            emit buzzerInstruction();
        }
        else if (rawLine == "Test lung") {
            emit testLungInstruction();
        }        else if (rawLine == "Self-test completed") {
            emit selfTestCompleted();
        } else {
            qDebug() << "Unhandled status message:" << rawLine;
        }

        return;
    }

    QStringList recordStrings = rawLine.split('$');
    if (recordStrings.isEmpty()) return;

    QVariantList variantList;
    for (const QString &field : recordStrings) {
        variantList.append(QVariant(field.trimmed()));
    }

    if (variantList.isEmpty()) return;

    QString packetType = variantList[0].toString();

    if (packetType == "P1" && variantList.size() >= 19) {
        Packet_1 p1;
        p1.P1 = variantList[0].toString();
        p1.Sequence_Number = variantList[1].toString();
        p1.Mode = variantList[2].toString();
        p1.Patient_Type = variantList[3].toString();
        p1.FLow_Rate = variantList[4].toString();
        p1.Measured_Volume = variantList[5].toString();
        p1.PS11 = variantList[6].toString();
        p1.PS12 = variantList[7].toString();
        p1.Measured_CO2 = variantList[8].toString();
        p1.Measured_O2 = variantList[9].toString();
        p1.Gas_Analyzer_Pressure = variantList[10].toString();
        p1.Measured_PS13 = variantList[11].toString();
        p1.Device_State = variantList[12].toString();
        p1.Breath_Count = variantList[13].toString();
        p1.Ventilation_State = variantList[14].toString();
        p1.Ins_or_Exp_Time = variantList[15].toString();
        p1.Trigger_State = variantList[16].toString();
        p1.Error = variantList[17].toString();
        p1.CRC = variantList[18].toString();

        insertPacket1(p1);
    }
    else if (packetType == "P2" && variantList.size() >= 28) {
        Packet_2 p2;
        p2.P2 = variantList[0].toString();
        p2.Sequence_Number = variantList[1].toString();
        p2.PS01 = variantList[2].toString();
        p2.PS02 = variantList[3].toString();
        p2.PS03 = variantList[4].toString();
        p2.PS04 = variantList[5].toString();
        p2.PS05 = variantList[6].toString();
        p2.PS06 = variantList[7].toString();
        p2.PS07 = variantList[8].toString();
        p2.PS08 = variantList[9].toString();
        p2.PS09 = variantList[10].toString();
        p2.PS10 = variantList[11].toString();
        p2.Atmosphereic_Pressure = variantList[12].toString();
        p2.Measured_LungResistance = variantList[13].toString();
        p2.Measured_Lung_Compilance = variantList[14].toString();
        p2.Patient_Mouth_temp = variantList[15].toString();
        p2.Bypass_indicator = variantList[16].toString();
        p2.Power_indicator = variantList[17].toString();
        p2.Battery_Charging_Indicator = variantList[18].toString();
        p2.Battery1 = variantList[19].toString();
        p2.Battery2 = variantList[20].toString();
        p2.Main_Controller_Board_Temperature = variantList[21].toString();
        p2.Gas_Analyzer_Board_Temperature = variantList[22].toString();
        p2.Battery_Board_Temperature = variantList[23].toString();
        p2.Sec = variantList[24].toString();
        p2.Alarm = variantList[25].toString();
        p2.Error = variantList[26].toString();
        p2.CRC = variantList[27].toString();

        insertPacket2(p2);
    }
    else {
        qWarning() << "Invalid or unrecognized packet format. Field count:" << variantList.size();
    }
}

// void Data::sendDatatoUsb(QString sendData)
// {
//     QString startBit = "";
//     emit notify_write_to_USB(sendData);

//     QString defaultCommand = "000000000001A05.0000.00010000.0000000.00000.00000.000210.00151.03.0100000000000090.0000000.000000000\r";
//     QString command = "";

//     if (sendData == "Sfw\r" || sendData=="Sst1\r") {
//         isSelfStartTest = false;
//     }
//     else {
//         // qDebug() << "Coming to data.cpp sendDatatoUsb with command:" << sendData;

//         if (sendData == "start" || sendData == "Resume") {
//             startStatus = 1;
//             startBit = "S1";
//             uniqueId=date1.toString("yyyyMMddhhmmss");
//             latestPacketId = uniqueId;

//             command = startBit + defaultCommand;
//             qDebug() << "Start/Resume command: " << command;
//         }
//         else {
//             startStatus = 0;
//             startBit = "S0";
//             uniqueId=date1.toString("yyyyMMddhhmmss");

//             command = startBit + defaultCommand;
//             qDebug() << "Stop or pause command: " << command;
//         }

//         if (DeviceConnected) {
//             emit notify_write_to_USB(command);
//         } else {
//             qDebug() << "Error: Device is not connected. Command not sent.";

//         }
//     }
// }
void Data::sendDatatoUsb(QString sendData)
{
    QString startBit = "";
    QString defaultCommand = "000000000001A05.0000.00010000.0000000.00000.00000.000210.010101.03.0100000000000090.0000000.000000000\r";
    QString command = "";

    if (sendData == "SPass\r" || sendData == "SFail\r" || sendData == "SAbort\r") {
        emit notify_write_to_USB(sendData);
        return;
    }

    // Disable self-start if specific commands are received
    if (sendData == "Sfw\r" || sendData == "Sst1\r") {
        isSelfStartTest = false;
        emit notify_write_to_USB(sendData);
        return;
    }

    // Handle start/resume
    if (sendData == "start" || sendData == "Resume") {
        startStatus = 1;
        startBit = "S1";
        uniqueId = date1.toString("yyyyMMddhhmmss");
        latestPacketId = uniqueId;

        command = startBit + defaultCommand;
        qDebug() << "Start/Resume command: " << command;
        if (DeviceConnected) {
            emit notify_write_to_USB(command);
        } else {
            qDebug() << "Error: Device is not connected. Command not sent.";
        }
        return;
    }

    // Handle stop/pause or any 6 command
    startStatus = 0;
    startBit = "S0";
    uniqueId = date1.toString("yyyyMMddhhmmss");
    command = startBit + defaultCommand;
    qDebug() << "Stop or pause command: " << command;
    if (DeviceConnected) {
        emit notify_write_to_USB(command);
    } else {
        qDebug() << "Error: Device is not connected. Command not sent.";
    }
}


void Data::parseSelfTestResponse(QString response)
{
    if (response.startsWith("ST$4$")) {
        bool success="true";
        QString val = response.mid(5);
        qDebug()<<val<<"of flow";

        currentLogInfo.setFlow_sensor((val == "1" || val=="0") ? "Pass" : "Fail");
        emit flowSensorStatus(success);
        hasFlow = true;
    }

    else if (response.startsWith("ST$5$")) {
        bool success="true";

        QString val = response.mid(5);
        qDebug()<<val<<"of gas";

        currentLogInfo.setFiveGas_analyser(val != "0" ? "Pass" : "Fail");

        emit gasAnalyzerStatus(success);
        hasGas = true;
    }

    else if (response.startsWith("ST$6$")) {
        bool success="true";

        QString val = response.mid(5);
        qDebug()<<val<<"of leak test";
        currentLogInfo.setLeakage((val == "1" || val=="0") ? "Pass" : "Fail");

        emit leakTestStatus(success);
        hasLeak = true;
    }
    else if (response.startsWith("ST$1$")) {
        QStringList fields = response.split('$');
        if (fields.size() == 6) {
            QString command = fields[0];
            QString type = fields[1];
            QString indicator = fields[2];
            QString status = fields[3];
            QString battery1 = fields[4];
            QString battery2 = fields[5];

            emit batteryTestPassed();
        } else {
            qWarning() << "Unexpected battery response format:" << response;
        }

        // if (hasFlow && hasGas && hasLeak) {
        //         databaseManager::instance()->insertSelfTestEntry();
        //         hasFlow = false;
        //         hasGas = false;
        //         hasLeak = false;
        //         currentLogInfo = logInfo();
        //     } else {
        //         qWarning() << "Self-test ID not set. Cannot save result.";
        //     }



    }

    else if (response.startsWith("ST$2$")) {
        QStringList parts = response.split('$');
        if (parts.size() == 6) {
            QString command = parts[0];      // "ST"
            QString type = parts[1];         // "2"
            QString ps01 = parts[2];         // "0"
            QString ps02 = parts[3];         // "0"
            QString ps03 = parts[4];         // "0"
            QString ps04 = parts[5];         // "0"



            emit pressureTestPassed();
        } else {
            qWarning() << "Unexpected pressure test format:" << response;
        }
    }
    else if (response.startsWith("ST$3$")) {
        QStringList parts = response.split('$');
        if (parts.size() == 10) {
            QStringList psValues = parts.mid(2, 8);



            emit packet2TestPassed();
        } else {
            qWarning() << "Unexpected packet2 format:" << response;
        }
    }
    // if (hasFlow && hasGas && hasLeak) {

        //         databaseManager::instance()->insertSelfTestEntry();
        //     hasFlow = false;
        //     hasGas = false;
        //     hasLeak = false;
        //     currentLogInfo = logInfo();  // Reset object
        //     } else {
        //         qWarning() << "Self-test ID not set. Cannot save result.";
        //     }

}


// void Data::sendDatatoUsb(QString sendData)
// {


//     qDebug() <<"In send DataUSB fun";
//     if(isSelfStartTest)
//     {
//         emit notify_toWrite_to_USB(usbDevice_WriteLine,sendData);
//         if(sendData=="Sfw\r")
//         {
//             isSelfStartTest=false;
//         }
//     }
//     else
//     {
//         vetilatorStart_status=1;
//         qDebug()<<"coming to data.cpp sendDatatoUsb"<<sendData;

//         date1 = QDateTime::currentDateTime();
//         qDebug() <<"step 1";

//         // qDebug()<<"date :"<<uniqueId;

//         QString newFt_string=objControl_packet.getFormatStringV2();
//         qDebug() <<"step 2";

//         QString newFt="newFt_string";
//         qDebug() <<"step 3";

//         QString startBit="";
//         if(sendData == "start")
//         {
//             excel_timerstart();

//             qDebug() << "inside start";
//             startStatus = 1;
//             listPacket1s.clear();
//             acktobeSent = true;
//             uniqueId = date1.toString("yyyyMMddhhmmss");

//             // Create a new folder inside "C:/DFF_Excels/" using the uniqueId
//             rootpath = "C:/DFF_Excels/";
//             QString newFolderPath = rootpath + uniqueId;
//             QDir dir;
//             if (!dir.exists(newFolderPath)) {
//                 dir.mkpath(newFolderPath);  // Create directory if it doesn't exist
//             }

//             // Set path to save Excel files inside the new folder
//             path = newFolderPath + "/write.xlsx";

//             // emit obj_procedure.notify_insertProcedure(global_PatientId, uniqueId, date1);
//             startBit = "S1";
//         }
//         else if(sendData == "Resume")
//         {
//             startStatus = 1;
//             listPacket1s.clear();
//             uniqueId = date1.toString("yyyyMMddhhmmss");
//             acktobeSent = true;
//             startBit = "S1";
//             // emit obj_procedure.notify_insertProcedure(global_PatientId, uniqueId, date1);
//         }
//         else
//         {

//             startStatus = 0;
//             acktobeSent = false;
//             globalPacketCount = 0;
//             globalAckCount = 1;
//             startBit = "S0";
//             current_time = QDateTime::currentDateTime().toLocalTime().toString("yyyyMMdd_hhmmss");




//         }

//         objGUI_SetValues.UniqueId=uniqueId;
//         objGUI_SetValues.Start= startBit;
//         /*QString*/ newFt=startBit+newFt_string;


//         qDebug()<<"send to usb :"<<newFt;

//         // emit objGUI_SetValues.notifyInsertSetValues();
//         emit notify_toWrite_to_USB(usbDevice_WriteLine,newFt);
//     }
//     //    emit notify_toWrite_to_USB(usbDevice_ReadLine_v2,newFt);

// }


void Data::detectReadWritePorts()
{
    const auto ports = QSerialPortInfo::availablePorts();

    for (const QSerialPortInfo &port : ports) {
        QString portName = port.portName();
        quint16 vid = port.vendorIdentifier();
        quint16 pid = port.productIdentifier();
        QString description=port.description();



        if ((vid == 0x0403a && pid == 0x6001) || (description=="USB Serial Port")) {
            readPortName = portName;
        }


        if (vid == 0x1cbea && pid == 0x00fd || description=="USB Serial Device" ) {
            writePortName = portName;
        }
    }

    if (!readPortName.isEmpty() && !writePortName.isEmpty()) {
        qDebug() << "Assigned readPort:" << readPortName
                 << "writePort:" << writePortName;
    } else {
        qDebug() << "Failed to detect both read/write ports correctly.";
    }
}

QString Data::getConnectionString()
{
    // QSettings settings("C:/Users/Kavya E P/Desktop/Config.ini",QSettings::IniFormat);

    QSettings settings("C://Config.ini",QSettings::IniFormat);
    settings.beginGroup("Database");
    QString strMode = settings.value("ConnectionString","").toString();
    settings.endGroup();
    return strMode;
}


void Data::connectToDB()
{
    if (QSqlDatabase::contains("data_connection")) {
        m_database = QSqlDatabase::database("data_connection");
    } else {
        m_database = QSqlDatabase::addDatabase("QPSQL", "data_connection");

        QString conctnString = getConnectionString(); // reads from Config.ini
        QStringList parts = conctnString.split(QRegExp("\\s+"), Qt::SkipEmptyParts);
        QMap<QString, QString> params;
        for (const QString &part : parts) {
            QStringList keyValue = part.split('=');
            if (keyValue.size() == 2)
                params[keyValue[0]] = keyValue[1];
        }

        m_database.setHostName(params.value("Host", "127.0.0.1"));
        m_database.setPort(params.value("Port", "5432").toInt());
        m_database.setDatabaseName(params.value("DatabaseName", ""));
        m_database.setUserName(params.value("Username", ""));
        m_database.setPassword(params.value("Password", ""));
    }
}

void Data::openDB()
{
    if(m_database.open())
    {

        qDebug() << "Database opened!?????";
    }
    else
    {
        m_database.open();
    }

}

QVariantList Data::procedurelist()
{
    qDebug() << "in procedure list in database";

    QSqlQuery query(m_database);
    if (!query.exec("EXEC sp_procedureData")) {
        qDebug() << "Stored procedure execution failed:" << query.lastError();
        return QVariantList();
    }

    QVariantList variantList;
    while (query.next()) {
        QVariantMap map;
        map["Id"] = query.value("Id").toInt();
        map["ProcedureId"] = query.value("ProcedureId").toString();
        map["StartTime"] = query.value("StartTime").toString();
        map["EndTime"] = query.value("EndTime").toString();
        map["Packet1Count"] = query.value("Packet_1_Count").toInt();
        map["Packet2Count"] = query.value("Packet_2_Count").toInt();



        variantList.append(map);
        // qDebug() << "Current variantList:" << variantList;
    }

    if (variantList.isEmpty()) {
        qDebug() << "No records found.";
    }
    return variantList;
}


// -- FUNCTION: public.spselect_selftestreports()

//              -- DROP FUNCTION IF EXISTS public.spselect_selftestreports();

// CREATE OR REPLACE FUNCTION public.spselect_selftestreports(
//                                      )
//     RETURNS TABLE(id integer, date date, time_text text, computed_tv numeric, rr numeric, ins_or_exp_time text, measured_lungresistance text, battery1 text, battery2 text, main_controller_board_temperature text, gas_analyzer_board_temperature text, battery_board_temperature text, ps01 text, ps02 text, ps03 text, ps04 text, ps05 text, ps06 text, ps07 text, ps08 text, ps09 text, ps10 text, ps11 text, ps12 text, measured_ps13 text, flowsensorstatus text, gasanalyzerstatus text, leakteststatus text)
//     LANGUAGE 'plpgsql'
//     COST 100
//     VOLATILE PARALLEL UNSAFE
//     ROWS 1000

//     AS $BODY$
//     BEGIN
//     RETURN QUERY
//     SELECT
//     p1.id,
//     CAST(p1.datetime AS DATE),
//     TO_CHAR(p1.datetime, 'HH24:MI:SS'),
//     b.computed_tv,
//     b.rr,
//     p1.ins_or_exp_time,
//     CAST(p2.measured_lungresistance AS text),
//     CAST(p2.battery1 AS text),
//     CAST(p2.battery2 AS text),
//     CAST(p2.main_controller_board_temperature AS text),
//     CAST(p2.gas_analyzer_board_temperature AS text),
//     CAST(p2.battery_board_temperature AS text),
//     CAST(p2.ps01 AS text),
//     CAST(p2.ps02 AS text),
//     CAST(p2.ps03 AS text),
//     CAST(p2.ps04 AS text),
//     CAST(p2.ps05 AS text),
//     CAST(p2.ps06 AS text),
//     CAST(p2.ps07 AS text),
//     CAST(p2.ps08 AS text),
//     CAST(p2.ps09 AS text),
//     CAST(p2.ps10 AS text),
//     CAST(p1.ps11 AS text),
//     CAST(p1.ps12 AS text),
//     CAST(p1.measured_ps13 AS text),
//     r.flowsensorstatus,
//     r.gasanalyzerstatus,
//     r.leakteststatus
//     FROM tblbreaths b
//     INNER JOIN tbl_packet1_new p1 ON b.id = p1.id
//       INNER JOIN tbl_packet2_new_ p2 ON b.id = p2.id
//       LEFT JOIN selftestreport r ON r.id = p1.id
//       ORDER BY p1.datetime ASC;
// END;
// $BODY$;

// ALTER FUNCTION public.spselect_selftestreports()
//     OWNER TO postgres;












