#ifndef FROM_FIRMWARE_TEMP_H
#define FROM_FIRMWARE_TEMP_H

#include <QObject>
#include<QString>


class from_firmware_temp
{
public:
    from_firmware_temp();
    from_firmware_temp(int m_Id,double m_p1, double m_p2, double m_p3,double m_p4,double m_p5,double m_p6,
                                    double m_p7,double m_p8,double m_p9,double m_p10,double m_p11,double m_p12,
                                    double m_p13,double m_O2,double m_Co2,QString m_flow,QString m_Tv,double m_Count,
                       double m_divider,QString m_Indicator);
    int getId();
    double getP1();
    double getP2();
    double getP3();
    double getP4();
    double getP5();
    double getP6();
    double getP7();
    double getP8();
    double getP9();
    double getP10();
    double getP11();
    double getP12();
    double getP13();
    double getO2();
    double getCo2();
    QString getFlow();
    QString getTidalVolume();
    double getCount();
    double getDivider();
    QString getIndicator();

    void setId(int id);
    void setP1(double p1);
    void setP2(double p2);
    void setP3(double p3);
    void setP4(double p4);
    void setP5(double p5);
    void setP6(double p6);
    void setP7(double p7);
    void setP8(double p8);
    void setP9(double p9);
    void setP10(double p10);
    void setP11(double p11);
    void setP12(double p12);
    void setP13(double p13);
    void setO2(double o2);
    void setCo2(double co2);
    void setFlow(QString flow);
    void setTidalVolume(QString volume);
    void setCount(double count);
    void setDivider(double divider);
    void setIndicator(QString indicator);

    int m_Id;
    double m_p1;
    double m_p2;
    double m_p3;
    double m_p4;
    double m_p5;
    double m_p6;
    double m_p7;
    double m_p8;
    double m_p9;
    double m_p10;
    double m_p11;
    double m_p12;
    double m_p13;
    double m_O2;
    double m_Co2;
    QString m_flow;
    QString m_Tv;
    double m_Count;
    double m_divider;
    QString m_Indicator;

};

#endif // FROM_FIRMWARE_TEMP_H
