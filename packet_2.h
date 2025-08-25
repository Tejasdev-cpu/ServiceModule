#ifndef PACKET_2_H
#define PACKET_2_H


#include <QDebug>
class Packet_2
{
public:
    Packet_2();
    QString P2;
    QString Mode;
    QString Patient_Type;
    QString PS01;
    QString PS02;
    QString PS03;
    QString PS04;
    QString PS05;
    QString PS06;
    QString PS07;
    QString PS08;
    QString PS09;
    QString PS10;
    QString Atmosphereic_Pressure;
    QString Measured_LungResistance;
    QString Measured_Lung_Compilance;
    QString Patient_Mouth_temp;
    QString Bypass_indicator;
    QString Power_indicator;
    QString Battery_Charging_Indicator;
    QString Battery1;
    QString Battery2;
    QString Main_Controller_Board_Temperature;
    QString Gas_Analyzer_Board_Temperature;
    QString Battery_Board_Temperature;
    QString Sec;
    QString Alarm;
    QString Error;
    QString CRC;
    QString counter;
    QString RTC_seconds;
    QString Sequence_Number;


};

#endif // PACKET_2_H
