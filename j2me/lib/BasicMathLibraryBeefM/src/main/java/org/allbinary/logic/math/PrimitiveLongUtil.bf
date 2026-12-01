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

    public class PrimitiveLongUtil
    {
        public LogUtil logUtil;
        public int32 powerOfTen;
        public int32 maxValue;
        public int32 maxDigits;
        public char16[] charArray;
        public int32 currentTotalDigits;
        public PrimitiveLongSingleton primitiveLongSingleton;

        public void jfields_PrimitiveLongUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.primitiveLongSingleton = PrimitiveLongSingleton.getInstance();
        }
    

        public static PrimitiveLongUtil createPowerOfTen(int32 powerOfTen)
        {
        PrimitiveLongUtil primitiveLongUtil = new PrimitiveLongUtil(powerOfTen, NullUtil.getInstance().NULL_OBJECT);
        if ((powerOfTen % 10) != 0)
        {
            LogUtil logUtil = LogUtil.getInstance();
            CommonStrings commonStrings = CommonStrings.getInstance();
            logUtil.put(commonStrings.EXCEPTION, primitiveLongUtil, commonStrings.CONSTRUCTOR, new JException("Max must be power of 10"));
        }
        return primitiveLongUtil;
        }
    

        public this(int32 powerOfTen, Object unused)
        {
            this.jfields_PrimitiveLongUtil();
        this.maxDigits = MathUtil.getInstance().getTotalDigits(powerOfTen);
        this.powerOfTen = powerOfTen;
        this.maxValue = (powerOfTen * 10) - 1;
        this.charArray = new char16[this.maxDigits];
        }
    

        public virtual char16[] getCharArray(int32 value)
        {
        if (value < 10)
        {
            this.setCurrentTotalDigits(1);
            return this.primitiveLongSingleton.NUMBER_CHAR_ARRAYS[value];
        }
        if (value > this.maxValue)
        {
            this.setCurrentTotalDigits(3);
            return this.primitiveLongSingleton.UNK;
        }
        int32 index = 0;
        int32 div = this.powerOfTen;
        int32 lastValue = 0;
        while (div >= 1)
        {
            int32 digit = (value - lastValue) / div;
            if ((digit >= 0) && (digit < 10))
            {
                if ((digit == 0) && (index == 0))
                {
                }
                else
                {
                    this.charArray[index++] = this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[digit];
                }
                lastValue += (digit * div);
            }
            div = div / 10;
        }
        this.setCurrentTotalDigits(index);
        return this.charArray;
        }
    

        public void setCurrentTotalDigits(int32 currentTotalDigits)
        {
        this.currentTotalDigits = currentTotalDigits;
        }
    

        public virtual int32 getCurrentTotalDigits()
        {
        return this.currentTotalDigits;
        }
    

        public virtual int32 getMaxDigits()
        {
        return this.maxDigits;
        }
    }
}

