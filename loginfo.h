#ifndef LOGINFO_H
#define LOGINFO_H

#include <QObject>
#include <QDateTime>
class logInfo
{
public:
    QString m_strId;
    QString m_strDate;
    QString m_strTime;
    QString m_PIP;
    QString m_PEEP;
    QString m_O2;
    QString m_Tv;
    QString m_MinV;
    QString m_RR;
    QString m_Res;
    QString m_Ie;
    QString m_Sensory_caliration;
    QString m_Leakage;
    QString m_flow_sensor;
    QString m_five_gas_analyser;
    QString m_Battery_1;
    QString m_Battery_2;
    QString m_Main_Controller_Board_Temperature;
    QString m_Gas_Analyzer_Board_Temperature;
    QString m_Battery_Board_Temperature;
    QString m_PS01;
    QString m_PS02;
    QString m_PS03;
    QString m_PS04;
    QString m_PS05;
    QString m_PS06;
    QString m_PS07;
    QString m_PS08;
    QString m_PS09;
    QString m_PS10;
    QString m_PS11;
    QString m_PS12;
    QString m_PS13;

    QDate m_mfg_date;
    QDate m_expiry_date;

    QString m_Result;


    QString m_bom_id;
    QString m_prod_name;
    QString m_part_no;
    QString m_part_description;
    QString m_active_or_obsolete;
    QString m_manufacturer;
    QString m_manufacturing_part_number;

    QString m_warranty;
    QString m_unit_cost;
    QString m_quantity;
    QString m_total;






    QString m_strEventName;
    logInfo();
    logInfo(QString strDate, QString strTime,QString strEventName);
    //logInfo(const logInfo &objLog);
    void setId(QString strId);
    QString getId();
    void setEventName(QString eventName);
    QString getEventName();
    void setDate(QString strDate);
    QString getDate();
    void setTime(QString strTime);
    QString getTime();
    void setPIP(QString eventName);
    QString getPIP();
    void setPEEP(QString strDate);
    QString getPEEP();
    void setO2(QString strDate);
    QString getO2();
    void setRR(QString strRRate);
    QString getRR();
    void setIE(QString strIe);
    QString getIE();
    void setRes(QString strRes);
    QString getRes();
    void setTidalVolume(QString strTv);
    QString getTidalVolume();
    void setMinutVolume(QString strMv);
    QString getMinutVolume();
    void setSensory_caliration(QString str_Sensory_caliration);
    QString getSensory_caliration();

    void setLeakage(QString str_Leakage);
    QString getLeakage() const;

    void setFlow_sensor(QString str_flow_sensor);
    QString getFlow_sensor() const;

    void setFiveGas_analyser(QString str_fiveGas_analyser);
    QString getFiveGas_analyser() const;

    void setBattery_1(QString str_Battery_1);
    QString getBattery_1();
    void setMfgDate(const QDate &date);
    QDate getMfgDate() const;

    void setExpiryDate(const QDate &date);
    QDate getExpiryDate() const;
    void setBattery_2(QString str_Battery_2);
    QString getBattery_2();

    void setMain_Controller_Board_Temperature(QString str_Main_Controller_Board_Temperature);
    QString getMain_Controller_Board_Temperature();

    void setGas_Analyzer_Board_Temperature(QString str_Gas_Analyzer_Board_Temperature);
    QString getGas_Analyzer_Board_Temperature();

    void setBattery_Board_Temperature(QString str_Battery_Board_Temperature);
    QString getBattery_Board_Temperature();


    void setPS01(QString str);
    QString getPS01();
    void setPS02(QString str);
    QString getPS02();
    void setPS03(QString str);
    QString getPS03();
    void setPS04(QString str);
    QString getPS04();
    void setPS05(QString str);
    QString getPS05();
    void setPS06(QString str);
    QString getPS06();
    void setPS07(QString str);
    QString getPS07();
    void setPS08(QString str);
    QString getPS08();
    void setPS09(QString str);
    QString getPS09();
    void setPS10(QString str);
    QString getPS10();
    void setPS11(QString str);
    QString getPS11();
    void setPS12(QString str);
    QString getPS12();
    void setPS13(QString str);
    QString getPS13();

    void setResult(QString str_Result);
    QString getResult();
    void setBomId(QString str);
    QString getBomId();

    void setPartNo(QString str);
    QString getPartNo();

    void setPartDescription(QString str);
    QString getPartDescription();

    void setActiveOrObsolete(QString str);
    QString getActiveOrObsolete();

    void setManufacturer(QString str);
    QString getManufacturer();

    void setManufacturingPartNumber(QString str);
    QString getManufacturingPartNumber();


    void setProdName(QString str);
    QString getProdName();


    void setWarranty(QString str);
    QString getWarranty();
    void setUnitCost(QString str);
    QString getUnitCost();

    void setQuantity(QString str);
    QString getQuantity();

    void setTotal(QString str);
    QString getTotal();

public:






};



#endif // LOGINFO_H
