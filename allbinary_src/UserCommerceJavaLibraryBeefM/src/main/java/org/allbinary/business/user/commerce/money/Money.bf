// Generated Code Do Not Modify
//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
// 
// By agreeing to this license you and any business entity you represent are
// legally bound to the AllBinary Open License Version 1 legal agreement.
// 
// You may obtain the AllBinary Open License Version 1 legal agreement from
// AllBinary or the root directory of AllBinary's AllBinary Platform repository.
// 
// Created By: Travis Berthelot
//  
namespace AllBinary
{

    public class Money
    {
        public Object units;
        public String DEFAULT_CURRENCY;

        public void jfields_Money()
        {
            this.DEFAULT_CURRENCY = "USD";
        }
    

        public this(Money money)
        {
            this.jfields_Money();
        this.units = JR.boxLong(money.getUnits());
        }
    

        public this()
        {
            this.jfields_Money();
        this.units = JR.boxLong(0);
        }
    

        public this(String usDollarStr)
        {
            this.jfields_Money();
        if ((usDollarStr != null) && StringValidationUtil.getInstance().isNumber(usDollarStr))
        {
            this.units = JR.boxLong(this.convertUsdToUnits(usDollarStr));
        }
        }
    

        public this(int64 units)
        {
            this.jfields_Money();
        this.units = JR.boxLong(units);
        }
    

        public virtual bool isValid()
        {
        if (((this.units != null) && (JR.longValue(this.units) > 0)) && (JR.longValue(this.units) < JLong.MAX_VALUE))
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual void add(Money moreMoney)
        {
        this.add(JR.toString(moreMoney));
        }
    

        public virtual void add(String usDollarStr)
        {
        this.units = JR.boxLong(JR.longValue(this.units) + this.convertUsdToUnits(usDollarStr));
        }
    

        public virtual void subtract(String usDollarStr)
        {
        this.units = JR.boxLong(JR.longValue(this.units) - this.convertUsdToUnits(usDollarStr));
        }
    

        public virtual void multiply(Object multiplier)
        {
        this.units = JR.boxLong(JR.longValue(JR.boxFloat(JR.longValue(this.units) * JR.floatValue(multiplier))));
        }
    

        public virtual void multiply(int32 multiplier)
        {
        this.units = JR.boxLong(JR.longValue(this.units) * multiplier);
        }
    

        public String convertUnitsTo(String currency)
        {
        StringMaker stringBuffer = new StringMaker();
        if (JString.compareTo(currency, this.DEFAULT_CURRENCY) == 0)
        {
            int64 dollar = JR.longValue(this.units) / 100;
            int64 cents = JR.longValue(this.units) - (dollar * 100);
            stringBuffer.append_(JR.toString(JR.boxLong(dollar)));
            stringBuffer.append_(AbPathData.getInstance().EXTENSION_SEP);
            if (cents < 10)
            {
                stringBuffer.append_(CommonPhoneStrings.getInstance().ZERO);
            }
            stringBuffer.append_(JR.toString(JR.boxLong(cents)));
        }
        return JR.toString(stringBuffer);
        }
    

        public int64 convertUsdToUnits(String usDollarStr)
        {
        int64 localUnit = 0;
        int32 index = JString.indexOf(usDollarStr, AbPathData.getInstance().EXTENSION_SEP);
        StringUtil stringUtil = StringUtil.getInstance();
        String dollarStr = stringUtil.EMPTY_STRING;
        String centsStr = stringUtil.EMPTY_STRING;
        if (index < 1)
        {
            dollarStr = JString.newString(usDollarStr);
            centsStr = "00";
        }
        else
        {
            dollarStr = JString.newString(JString.substring(usDollarStr, 0, index));
            centsStr = JString.newString(JString.substring(usDollarStr, index + 1));
        }
        localUnit = JR.longValue(JR.boxLong(JR.longValue(JR.boxLong(dollarStr)) * 100));
        localUnit += JR.longValue(JR.boxLong(centsStr));
        return localUnit;
        }
    

        public virtual int64 getUnits()
        {
        return JR.longValue(this.units);
        }
    

        public virtual Object getUnitsLong()
        {
        return this.units;
        }
    

        public override String toString()
        {
        return JString.newString(this.convertUnitsTo(this.DEFAULT_CURRENCY));
        }
    }
}

