#ifndef PACKET_1_H
#define PACKET_1_H

#include <QDebug>

class Packet_1
{
public:
    Packet_1();

    int ProcedureId;
    QString  P1;
    QString Sequence_Number;
    QString Mode;
    QString Patient_Type;
    QString FLow_Rate;
    QString Measured_Volume;
    QString PS11;
    QString PS12;
    QString Measured_CO2;
    QString Measured_O2;
    QString Measured_PS13;
    QString Gas_Analyzer_Pressure;
    QString Device_State;
    QString Breath_Count;
    QString Ventilation_State;
    QString Ins_or_Exp_Time;
    QString Trigger_State;
    QString Error;
    QString CRC;
    QString Gas_analyser_counter;


};

#endif // PACKET_1_H
