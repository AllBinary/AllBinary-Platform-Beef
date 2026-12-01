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
        public static Log LOG;

        static this()
        {
            LogFactory.LOG = new Log(StringUtil.getInstance().EMPTY_STRING, NullUtil.getInstance().NULL_OBJECT, StringUtil.getInstance().EMPTY_STRING, NullUtil.getInstance().NULL_OBJECT);
        }

        public this()
        {
        }
    

        public static Log getInstanceD()
        {
        StringUtil stringUtil = StringUtil.getInstance();
        NullUtil nullUtil = NullUtil.getInstance();
        return new Log(stringUtil.EMPTY_STRING, nullUtil.NULL_OBJECT, stringUtil.EMPTY_STRING, nullUtil.NULL_OBJECT);
        }
    

        public static Log getInstance(String specialMessage, Object anyType, String functionName, Object exception)
        {
        return new Log(specialMessage, anyType, functionName, exception);
        }
    

        public static Log getInstanceF(String specialMessage, Object anyType, String functionName)
        {
        return LogFactory.LOG;
        }
    }
}

