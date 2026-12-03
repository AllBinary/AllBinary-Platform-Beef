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
        public LogFormatUtil logFormatUtil;
        public String LOG_SUCCESS;
        public static LogUtil instance;

        static this()
        {
            LogUtil.instance = new LogUtil();
        }

        public void jfields_LogUtil()
        {
            this.logFormatUtil = LogFormatUtil.getInstance();
            this.LOG_SUCCESS = "org.allbinary: ";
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
        if (log == null)
        {
            return;
        }
        String specialMessage = log.getSpecialMessage();
        Object anyType = log.getObject();
        String functionName = log.getFunctionName();
        Object exception = log.getThrowable();
        this.put(specialMessage, anyType, functionName, exception);
        }
    

        public virtual void putF(String specialMessage, Object anyType, String functionName)
        {
        String className = PreLogUtil.getClassName(anyType);
        if (className == null)
        {
            className = CommonStrings.getInstance().EMPTY;
        }
        String message = this.logFormatUtil.getS(className, functionName, specialMessage);
        PlayN playN = PlayN.getInstance();
        playN.log().debug(JR.cat(JR.str(this.LOG_SUCCESS), JR.str(message)));
        }
    

        public virtual void putFS(String specialMessage, String className, String functionName)
        {
        String message = this.logFormatUtil.getS(className, functionName, specialMessage);
        PlayN playN = PlayN.getInstance();
        playN.log().debug(JR.cat(JR.str(this.LOG_SUCCESS), JR.str(message)));
        }
    

        public virtual void put(String specialMessage, Object anyType, String functionName, Object exception)
        {
        String className = PreLogUtil.getClassName(anyType);
        if (className == null)
        {
            className = CommonStrings.getInstance().EMPTY;
        }
        String message = this.logFormatUtil.get(className, functionName, specialMessage, exception);
        PlayN playN = PlayN.getInstance();
        if (exception != null)
        {
            playN.log().error(JR.cat(JR.str(this.LOG_SUCCESS), JR.str(message)), ((JThrowable)(Object)(exception)));
        }
        else
        {
            playN.log().debug(JR.cat(JR.str(this.LOG_SUCCESS), JR.str(message)));
        }
        }
    }
}

