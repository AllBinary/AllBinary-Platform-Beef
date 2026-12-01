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
        public static LogUtil instance;
        public const String LOG_SUCCESS = "org.allbinary: ";

        static this()
        {
            LogUtil.instance = new LogUtil();
        }

        public void jfields_LogUtil()
        {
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
        String className = CommonStrings.getInstance().EMPTY;
        if (JR.getClass(anyType) != null)
        {
            className = JString.newString(JR.toString(new StringMaker().append_(JR.getClass(anyType)).append_(CommonSeps.getInstance().COLON).append_(JInteger.toHexString(TsUtil.getInstance().hashCode(anyType)))));
        }
        String message = this.logFormatUtil.getS(className, functionName, specialMessage);
        JSystem.out_.print(LogUtil.LOG_SUCCESS);
        JSystem.out_.println(message);
        }
    

        public virtual void putFS(String specialMessage, String className, String functionName)
        {
            var className = className;
        className = JString.newString(JR.toString(new StringMaker().append_(className).append_(CommonSeps.getInstance().COLON).append_(JInteger.toHexString(TsUtil.getInstance().hashCode(this.anyType)))));
        String message = this.logFormatUtil.getS(className, functionName, specialMessage);
        JSystem.out_.print(LogUtil.LOG_SUCCESS);
        JSystem.out_.println(message);
        }
    

        public virtual void put(String specialMessage, Object anyType, String functionName, Object exception)
        {
        String className = CommonStrings.getInstance().EMPTY;
        if (JR.getClass(anyType) != null)
        {
            className = JString.newString(JR.toString(new StringMaker().append_(JR.getClass(anyType)).append_(CommonSeps.getInstance().COLON).append_(JInteger.toHexString(TsUtil.getInstance().hashCode(anyType)))));
        }
        String message = this.logFormatUtil.get(className, functionName, specialMessage, exception);
        JSystem.out_.print(LogUtil.LOG_SUCCESS);
        JSystem.out_.println(message);
        }
    }
}

