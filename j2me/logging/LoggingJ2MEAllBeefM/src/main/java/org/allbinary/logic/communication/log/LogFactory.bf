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

    public class LogFactory
    {

        public this()
        {
        }
    

        public static Log getInstanceD()
        {
        StringUtil stringUtil = StringUtil.getInstance();
        NullUtil nullUtil = NullUtil.getInstance();
        return new Log(stringUtil.EMPTY_STRING, nullUtil.NULL_OBJECT, stringUtil.EMPTY_STRING, nullUtil.NULL_OBJECT);
        }
    

        public static Log getInstanceNoF(String specialMessage, Object anyType, Object exception)
        {
        return new Log(specialMessage, anyType, StringUtil.getInstance().EMPTY_STRING, exception);
        }
    

        public static Log getInstance(String specialMessage, Object anyType, String functionName, Object exception)
        {
        return new Log(specialMessage, anyType, functionName, exception);
        }
    

        public static Log getInstanceF(String specialMessage, Object anyType, String functionName)
        {
        NullUtil nullUtil = NullUtil.getInstance();
        return new Log(specialMessage, anyType, functionName, nullUtil.NULL_OBJECT);
        }
    }
}

