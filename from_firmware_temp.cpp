#include "from_firmware_temp.h"

from_firmware_temp::from_firmware_temp()
{

}

from_firmware_temp::from_firmware_temp( int Id, double p1, double p2, double p3, double p4, double p5, double p6, double p7, double p8, double p9, double p10, double p11, double p12, double p13, double O2, double Co2, QString flow, QString Tv, double Count, double divider, QString Indicatorv)
{
    this->m_Id = Id;
    this->m_p1 = p1;
    this->m_p2 = p2;
    this->m_p3 = p3;
    this->m_p4 = p4;
    this->m_p5 = p5;
    this->m_p6 = p6;
    this->m_p7 = p7;
    this->m_p8 = p8;
    this->m_p9 = p9;
    this->m_p10 = p10;
    this->m_p11 = p11;
    this->m_p12 = p12;
    this->m_p13 = p13;
    this->m_O2 = O2;
    this->m_Co2 = Co2;
    this->m_flow = flow;
    this->m_Tv = Tv;
    this->m_divider = divider;
    this->m_Count = Count;
    this->m_Indicator = Indicatorv ;
}

int from_firmware_temp::getId()
{
    return m_Id;
}

double from_firmware_temp::getP1()
{
    return m_p1;
}

double from_firmware_temp::getP2()
{
    return m_p2;
}

double from_firmware_temp::getP3()
{
    return m_p3;
}

double from_firmware_temp::getP4()
{
    return m_p4;
}

double from_firmware_temp::getP5()
{
    return m_p5;
}

double from_firmware_temp::getP6()
{
    return m_p8;
}

double from_firmware_temp::getP7()
{
    return m_p7;
}

double from_firmware_temp::getP8()
{
    return m_p8;
}

double from_firmware_temp::getP9()
{
    return m_p9;
}

double from_firmware_temp::getP10()
{
    return m_p10;
}

double from_firmware_temp::getP11()
{
    return m_p11;
}

double from_firmware_temp::getP12()
{
    return m_p12;
}

double from_firmware_temp::getP13()
{
    return m_p13;
}

double from_firmware_temp::getO2()
{
    return m_O2;
}

double from_firmware_temp::getCo2()
{
    return m_Co2;
}

QString from_firmware_temp::getFlow()
{
    return m_flow;
}

QString from_firmware_temp::getTidalVolume()
{
    return m_Tv;
}

double from_firmware_temp::getCount()
{
    return m_Count;
}

double from_firmware_temp::getDivider()
{
    return m_divider;
}

QString from_firmware_temp::getIndicator()
{
    return m_Indicator;
}

void from_firmware_temp::setId(int id)
{
    m_Id = id;
}

void from_firmware_temp::setP1(double p1)
{
    m_p1 = p1;

}

void from_firmware_temp::setP2(double p2)
{
    m_p2 = p2;
}

void from_firmware_temp::setP3(double p3)
{
    m_p3 = p3;
}

void from_firmware_temp::setP4(double p4)
{
    m_p4 = p4;
}

void from_firmware_temp::setP5(double p5)
{
    m_p5 = p5;
}

void from_firmware_temp::setP6(double p6)
{
    m_p6 = p6;
}

void from_firmware_temp::setP7(double p7)
{
    m_p7 = p7;
}

void from_firmware_temp::setP8(double p8)
{
    m_p8 = p8;
}

void from_firmware_temp::setP9(double p9)
{
    m_p9 = p9;
}

void from_firmware_temp::setP10(double p10)
{
    m_p10 = p10;
}

void from_firmware_temp::setP11(double p11)
{
    m_p11 = p11;
}

void from_firmware_temp::setP12(double p12)
{
    m_p12 = p12;
}

void from_firmware_temp::setP13(double p13)
{
    m_p13 = p13;
}

void from_firmware_temp::setO2(double o2)
{
    m_O2 = o2;
}

void from_firmware_temp::setCo2(double co2)
{
    m_Co2 = co2;
}

void from_firmware_temp::setFlow(QString flow)
{
    m_flow = flow;
}

void from_firmware_temp::setTidalVolume(QString volume)
{
    m_Tv = volume;
}

void from_firmware_temp::setCount(double count)
{
    m_Count = count;
}

void from_firmware_temp::setDivider(double divider)
{
    m_divider = divider;
}

void from_firmware_temp::setIndicator(QString indicator)
{
    m_Indicator = indicator;
}
