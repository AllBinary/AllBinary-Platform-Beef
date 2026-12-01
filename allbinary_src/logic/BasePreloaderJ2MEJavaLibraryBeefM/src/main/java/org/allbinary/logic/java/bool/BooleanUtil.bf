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

    public class BooleanUtil
    {
        public TsUtil tsUtil;
        public static BooleanUtil instance;

        static this()
        {
            BooleanUtil.instance = new BooleanUtil();
        }

        public void jfields_BooleanUtil()
        {
            this.tsUtil = TsUtil.getInstance();
        }
    

        public static BooleanUtil getInstance()
        {
        return BooleanUtil.instance;
        }
    

        public this()
        {
            this.jfields_BooleanUtil();
        }
    

        public virtual bool getFromString(String booleanString)
        {
        StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
        BooleanFactory booleanFactory = BooleanFactory.getInstance();
        if (stringValidationUtil.isEmpty(booleanString))
        {
            return false;
        }
        String booleanStringLowerCase = JString.toLowerCase(booleanString);
        if (this.tsUtil.compareTo(booleanStringLowerCase, booleanFactory.TRUE_STRING) == 0)
        {
            return true;
        }
        else if (this.tsUtil.compareTo(booleanStringLowerCase, booleanFactory.FALSE_STRING) == 0)
        {
            return false;
        }
        else
        {
            { JR.Throw(new JException("Invalid booleanString - Must be true or false")); return default; }
        }
        }
    

        public virtual bool isStringBoolean(String booleanString)
        {
        BooleanFactory booleanFactory = BooleanFactory.getInstance();
        String booleanStringLowerCase = JString.toLowerCase(booleanString);
        if ((JString.compareTo(booleanStringLowerCase, booleanFactory.TRUE_STRING) == 0) || (JString.compareTo(booleanStringLowerCase, booleanFactory.FALSE_STRING) == 0))
        {
            return true;
        }
        return false;
        }
    

        public virtual String toStringFromBooleanArray(bool[] booleanArray)
        {
        StringMaker stringMaker = new StringMaker();
        int32 size = ((int32)booleanArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            stringMaker.appendboolean(booleanArray[index]);
        }
        return JR.toString(stringMaker);
        }
    }
}

