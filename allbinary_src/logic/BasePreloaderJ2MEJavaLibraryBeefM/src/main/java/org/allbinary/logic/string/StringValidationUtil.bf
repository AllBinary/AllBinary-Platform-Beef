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

    public class StringValidationUtil
    {
        public StringUtil stringUtil;
        public TsUtil tsUtil;
        public static StringValidationUtil instance;

        static this()
        {
            StringValidationUtil.instance = new StringValidationUtil();
        }

        public void jfields_StringValidationUtil()
        {
            this.stringUtil = StringUtil.getInstance();
            this.tsUtil = TsUtil.getInstance();
        }
    

        public static StringValidationUtil getInstance()
        {
        return StringValidationUtil.instance;
        }
    

        public this()
        {
            this.jfields_StringValidationUtil();
        }
    

        public virtual bool containsSpaces(String value)
        {
        if (JString.indexOf(value, ((char16)' ')) >= 0)
        {
            return true;
        }
        return false;
        }
    

        public virtual bool isNumber(String value)
        {
        int32 numberOfDecimalPoints = 0;
        for (int32 index = 0; index < JString.length(value); index++)
        {
            char16 digit = JString.charAt(value, index);
            if ((!(this.isNumberFromChar(digit))) && (digit != ((char16)'.')))
            {
                return false;
            }
            if (digit == ((char16)'.'))
            {
                numberOfDecimalPoints++;
                if (numberOfDecimalPoints > 1)
                {
                    return false;
                }
            }
        }
        return true;
        }
    

        public virtual bool isNumberFromChar(char16 digit)
        {
        if ((((((((((digit != ((char16)'0')) && (digit != ((char16)'1'))) && (digit != ((char16)'2'))) && (digit != ((char16)'3'))) && (digit != ((char16)'4'))) && (digit != ((char16)'5'))) && (digit != ((char16)'6'))) && (digit != ((char16)'7'))) && (digit != ((char16)'8'))) && (digit != ((char16)'9')))
        {
            return false;
        }
        return true;
        }
    

        public virtual bool isValidRequired(String value, int32 min, int32 max)
        {
        if ((JString.length(value) < min) || (JString.length(value) > max))
        {
            return false;
        }
        return true;
        }
    

        public virtual bool isValidRequiredNumber(String value, int32 min, int32 max)
        {
        if ((this.isEmpty(value) || (JString.length(value) < min)) || (JString.length(value) > max))
        {
            return false;
        }
        if (!(this.isNumber(value)))
        {
            return false;
        }
        return true;
        }
    

        public virtual bool isValidNotRequired(String value, int32 min, int32 max)
        {
        if (JString.length(value) > 0)
        {
            if ((JString.length(value) < min) || (JString.length(value) > max))
            {
                return false;
            }
        }
        return true;
        }
    

        public virtual bool isValidNotRequiredNumber(String value, int32 min, int32 max)
        {
        if (JString.length(value) > 0)
        {
            if (((this.tsUtil.compareTo(value, this.stringUtil.NULL_STRING) == 0) || (JString.length(value) < min)) || (JString.length(value) > max))
            {
                return false;
            }
            if (!(this.isNumber(value)))
            {
                return false;
            }
        }
        return true;
        }
    

        public virtual bool isEmpty(String string_)
        {
        if ((this.tsUtil.compareTo(string_, this.stringUtil.NULL_STRING) != 0) && (this.tsUtil.compareTo(string_, this.stringUtil.EMPTY_STRING) != 0))
        {
            return false;
        }
        else
        {
            return true;
        }
        }
    }
}

