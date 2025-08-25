#include "loginfo.h"


logInfo::logInfo(QString strDate,QString strTime, QString strEventName)
{
    m_strDate = strDate;
    m_strEventName = strEventName;
    m_strTime=strTime;
}

//logInfo::logInfo(const logInfo &objLog)
//{
//    m_strDateTime = objLog.m_strDateTime;
//    m_strEventName = objLog.m_strEventName;
//}

void logInfo::setEventName(QString eventName)
{
    m_strEventName = eventName;
}

QString logInfo::getEventName()
{
    return m_strEventName;
}

//

void logInfo::setId(QString Id)
{
    m_strId = Id;
}

QString logInfo::getId()
{
    return m_strId;
}

void logInfo::setDate(QString strDate)
{
    m_strDate = strDate;
}

QString logInfo::getDate()
{
    return m_strDate;
}
void logInfo::setTime(QString strTime)
{
    m_strTime = strTime;
}

QString logInfo::getTime()
{
    return m_strTime;
}

void logInfo::setPIP(QString strPipVal)
{
    m_PIP = strPipVal;
}

QString logInfo::getPIP()
{
    return m_PIP;
}

void logInfo::setPEEP(QString strPeepVal)
{
    m_PEEP = strPeepVal;
}

QString logInfo::getPEEP()
{
    return m_PEEP;
}

void logInfo::setO2(QString strO2Val)
{
    m_O2 = strO2Val;
}

QString logInfo::getO2()
{
    return m_O2;
}

void logInfo::setRR(QString strRRate)
{
    m_RR = strRRate;
}

QString logInfo::getRR()
{
    return m_RR;
}

void logInfo::setIE(QString strIe)
{
    m_Ie = strIe;
}

QString logInfo::getIE()
{
    return m_Ie;

}

void logInfo::setRes(QString strRes)
{
    m_Res = strRes;
}

QString logInfo::getRes()
{
    return m_Res;
}

void logInfo::setTidalVolume(QString strTv)
{
    m_Tv = strTv;

}

QString logInfo::getTidalVolume()
{
    return m_Tv;
}

void logInfo::setMinutVolume(QString strMv)
{
    m_MinV = strMv;
}

QString logInfo::getMinutVolume()
{
    return m_MinV;
}


void logInfo::setSensory_caliration(QString str_Sensory_caliration)
{
    m_Sensory_caliration = str_Sensory_caliration;
}

QString logInfo::getSensory_caliration()
{
    return m_Sensory_caliration;
}


void logInfo::setLeakage(QString str_Leakage)
{
    m_Leakage = str_Leakage;
}

QString logInfo::getLeakage() const
{
    return m_Leakage;
}
QString logInfo::getFlow_sensor() const
{
    return m_flow_sensor;
}
void logInfo::setFlow_sensor(QString str_flow_sensor)
{
    m_flow_sensor=str_flow_sensor;
}

void logInfo::setFiveGas_analyser(QString str_fiveGas_analyser)
{
    m_five_gas_analyser=str_fiveGas_analyser;
}
QString logInfo::getFiveGas_analyser() const
{
    return m_five_gas_analyser;
}


void logInfo::setBattery_1(QString str_Battery_1)
{
    m_Battery_1 = str_Battery_1;
}

QString logInfo::getBattery_1()
{
    return m_Battery_1;
}

void logInfo::setMfgDate(const QDate &date) {
    m_mfg_date = date;
}

QDate logInfo::getMfgDate() const {
    return m_mfg_date;
}

void logInfo::setExpiryDate(const QDate &date) {
    m_expiry_date = date;
}

QDate logInfo::getExpiryDate() const {
    return m_expiry_date;
}

void logInfo::setBattery_2(QString str_Battery_2)
{
    m_Battery_2 = str_Battery_2;
}

QString logInfo::getBattery_2()
{
    return m_Battery_2;
}


void logInfo::setMain_Controller_Board_Temperature(QString str_Main_Controller_Board_Temperature)
{
    m_Main_Controller_Board_Temperature = str_Main_Controller_Board_Temperature;
}

QString logInfo::getMain_Controller_Board_Temperature()
{
    return m_Main_Controller_Board_Temperature;
}


void logInfo::setGas_Analyzer_Board_Temperature(QString str_Gas_Analyzer_Board_Temperature)
{
    m_Gas_Analyzer_Board_Temperature = str_Gas_Analyzer_Board_Temperature;
}

QString logInfo::getGas_Analyzer_Board_Temperature()
{
    return m_Gas_Analyzer_Board_Temperature;
}


void logInfo::setBattery_Board_Temperature(QString str_Battery_Board_Temperature)
{
    m_Battery_Board_Temperature = str_Battery_Board_Temperature;
}

QString logInfo::getBattery_Board_Temperature()
{
    return m_Battery_Board_Temperature;
}


void logInfo::setResult(QString str_Result)
{
    m_Result = str_Result;
}

QString logInfo::getResult()
{
    return m_Result;
}
void logInfo::setPS01(QString str) {
    m_PS01 = str;
}

QString logInfo::getPS01() {
    return m_PS01;
}

void logInfo::setPS02(QString str) {
    m_PS02 = str;
}

QString logInfo::getPS02() {
    return m_PS02;
}

void logInfo::setPS03(QString str) {
    m_PS03 = str;
}

QString logInfo::getPS03() {
    return m_PS03;
}

void logInfo::setPS04(QString str) {
    m_PS04 = str;
}

QString logInfo::getPS04() {
    return m_PS04;
}

void logInfo::setPS05(QString str) {
    m_PS05 = str;
}

QString logInfo::getPS05() {
    return m_PS05;
}

void logInfo::setPS06(QString str) {
    m_PS06 = str;
}

QString logInfo::getPS06() {
    return m_PS06;
}

void logInfo::setPS07(QString str) {
    m_PS07 = str;
}

QString logInfo::getPS07() {
    return m_PS07;
}

void logInfo::setPS08(QString str) {
    m_PS08 = str;
}

QString logInfo::getPS08() {
    return m_PS08;
}

void logInfo::setPS09(QString str) {
    m_PS09 = str;
}

QString logInfo::getPS09() {
    return m_PS09;
}

void logInfo::setPS10(QString str) {
    m_PS10 = str;
}

QString logInfo::getPS10() {
    return m_PS10;
}

void logInfo::setPS11(QString str) {
    m_PS11 = str;
}

QString logInfo::getPS11() {
    return m_PS11;
}

void logInfo::setPS12(QString str) {
    m_PS12 = str;
}

QString logInfo::getPS12() {
    return m_PS12;
}

void logInfo::setPS13(QString str) {
    m_PS13 = str;
}

QString logInfo::getPS13() {
    return m_PS13;
}

void logInfo::setBomId(QString str) { m_bom_id = str; }
QString logInfo::getBomId()  { return m_bom_id; }

void logInfo::setPartNo(QString str) { m_part_no = str; }
QString logInfo::getPartNo() { return m_part_no; }

void logInfo::setPartDescription(QString str) { m_part_description = str; }
QString logInfo::getPartDescription()  { return m_part_description; }

void logInfo::setActiveOrObsolete(QString str) { m_active_or_obsolete = str; }
QString logInfo::getActiveOrObsolete()  { return m_active_or_obsolete; }

void logInfo::setManufacturer(QString str) { m_manufacturer = str; }
QString logInfo::getManufacturer()  { return m_manufacturer; }

void logInfo::setManufacturingPartNumber(QString str) { m_manufacturing_part_number = str; }
QString logInfo::getManufacturingPartNumber()  { return m_manufacturing_part_number; }

void logInfo::setProdName(QString str)
{
     m_prod_name=str;
}

QString logInfo::getProdName()
{
    return m_prod_name;
}


void logInfo::setWarranty(QString str)
{
    m_warranty=str;
}

QString logInfo::getWarranty()
{
    return m_warranty;
}

void logInfo::setUnitCost(QString str) { m_unit_cost = str; }
QString logInfo::getUnitCost()  { return m_unit_cost; }

void logInfo::setQuantity(QString str) { m_quantity = str; }
QString logInfo::getQuantity()  { return m_quantity; }

void logInfo::setTotal(QString str) { m_total = str; }
QString logInfo::getTotal()  { return m_total; }



logInfo::logInfo()
{

}
