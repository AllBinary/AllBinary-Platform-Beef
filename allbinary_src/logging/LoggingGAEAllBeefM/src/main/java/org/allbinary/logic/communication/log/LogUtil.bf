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
        public Logger logger;
        public LogFormatUtil logFormatUtil;
        public static LogUtil instance;

        static this()
        {
            LogUtil.instance = new LogUtil();
        }

        public void jfields_LogUtil()
        {
            this.logger = Logger.getLogger("LogUtil");
            this.logFormatUtil = LogFormatUtil.getInstance();
        }
    

        public static LogUtil getInstance()
        {
        return LogUtil.instance;
        }
    

        public this()
        {
            this.jfields_LogUtil();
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
        this.put(specialMessage, anyType, functionName, NullUtil.getInstance().NULL_OBJECT);
        }
    

        public virtual void putFS(String specialMessage, String className, String functionName)
        {
        this.putS(specialMessage, className, functionName, NullUtil.getInstance().NULL_OBJECT);
        }
    

        public virtual void put(String specialMessage, Object anyType, String functionName, Object exception)
        {
        {
            String className = CommonStrings.getInstance().EMPTY;
            String clazz = JR.getClass(anyType);
            if (clazz != null)
            {
                className = clazz;
            }
            String message = this.logFormatUtil.getS(className, functionName, specialMessage);
            if (exception != null)
            {
                this.logger.log(Level.SEVERE, message, exception);
            }
            else
            {
                this.logger.log(Level.INFO, message);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
        }
        }
    

        public virtual void putS(String specialMessage, String className, String functionName, Object exception)
        {
        {
            String message = this.logFormatUtil.getS(className, functionName, specialMessage);
            if (exception != null)
            {
                this.logger.log(Level.SEVERE, message, exception);
            }
            else
            {
                this.logger.log(Level.INFO, message);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
        }
        }
    }
}

