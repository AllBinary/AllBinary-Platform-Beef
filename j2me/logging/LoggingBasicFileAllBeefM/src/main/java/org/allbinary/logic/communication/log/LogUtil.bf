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

    public class LogUtil
    {
        public static LogUtil instance;

        static this()
        {
            LogUtil.instance = new LogUtil();
        }
    

        public static LogUtil getInstance()
        {
        return LogUtil.instance;
        }
    

        public this()
        {
        }
    

        public virtual void putL(Log log)
        {
        String specialMessage = log.getSpecialMessage();
        Object anyType = log.getObject();
        String functionName = log.getFunctionName();
        Object exception = log.getThrowable();
        this.put(specialMessage, anyType, functionName, exception);
        }
    

        public virtual void putF(String specialMessage, Object anyType, String functionName)
        {
        FileLog.put(specialMessage, anyType, functionName);
        }
    

        public virtual void putFS(String specialMessage, String className, String functionName)
        {
        FileLog.put(specialMessage, className, functionName);
        }
    

        public virtual void put(String specialMessage, Object anyType, String functionName, Object exception)
        {
        FileLog.put(specialMessage, anyType, functionName, ((JThrowable)(Object)(exception)));
        }
    }
}

