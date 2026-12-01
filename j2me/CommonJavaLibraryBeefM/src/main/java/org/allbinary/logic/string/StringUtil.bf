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

    public class StringUtil
    {
        public String INIT_STRING;
        public String NULL_STRING;
        public String EMPTY_STRING;
        public String[] ONE_EMPTY_STRING_ARRAY;
        public String[][] ONE_EMPTY_STRING_ARRAY_OF_ARRAYS;
        public String[] stringArray;
        public static StringUtil instance;

        static this()
        {
            StringUtil.instance = new StringUtil();
        }

        public void jfields_StringUtil()
        {
            this.INIT_STRING = JString.newString("");
            this.NULL_STRING = "null";
            this.EMPTY_STRING = "";
            this.ONE_EMPTY_STRING_ARRAY = new String[] (this.EMPTY_STRING);
            this.ONE_EMPTY_STRING_ARRAY_OF_ARRAYS = JR.newArray2<String>(0, 0);
            this.stringArray = new String[0];
        }
    

        public static StringUtil getInstance()
        {
        return StringUtil.instance;
        }
    

        public this()
        {
            this.jfields_StringUtil();
        }
    

        public virtual String getNonNull(String string_)
        {
        return string_;
        }
    

        public virtual String[] getArrayInstance()
        {
        return this.stringArray;
        }
    

        public virtual int32 count(String string_, char16 aChar)
        {
        int32 count = 0;
        int32 size = JString.length(string_);
        for (int32 index = 0; index < size; index++)
        {
            if (JString.charAt(string_, index) == aChar)
            {
                count++;
            }
        }
        return count;
        }
    

        public virtual String toString(Object anyType)
        {
        if (anyType != null)
        {
            return JR.toString(anyType);
        }
        else
        {
            return this.NULL_STRING;
        }
        }
    }
}

