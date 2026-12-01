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
        public CommonSeps commonSeps;
        public LogFormatUtil logFormatUtil;
        public String LABEL;
        public static LogUtil instance;

        static this()
        {
            LogUtil.instance = new LogUtil();
        }

        public void jfields_LogUtil()
        {
            this.commonSeps = CommonSeps.getInstance();
            this.logFormatUtil = LogFormatUtil.getInstance();
            this.LABEL = "org.allbinary";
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
    

        public virtual void putFS(String specialMessage, String string_, String functionName)
        {
        this.putS(specialMessage, string_, functionName, NullUtil.getInstance().NULL_OBJECT);
        }
    

        public virtual void put(String specialMessage, Object anyType, String functionName, Object exception)
        {
        String className = this.LABEL;
        className = JString.newString(JR.toString(new StringMaker().append_(JR.getClass(anyType)).append_(this.commonSeps.COLON).append_(JInteger.toHexString(TsUtil.getInstance().hashCode(anyType)))));
        String message = this.logFormatUtil.get(className, functionName, specialMessage, exception);
        android.util.Log.i(this.LABEL, message);
        }
    

        public virtual void putS(String specialMessage, String string_, String functionName, Object exception)
        {
        String className = this.LABEL;
        className = JString.newString(JR.toString(new StringMaker().append_(string_).append_(this.commonSeps.COLON).append_(JInteger.toHexString(TsUtil.getInstance().hashCode(string_)))));
        String message = this.logFormatUtil.get(className, functionName, specialMessage, exception);
        android.util.Log.i(this.LABEL, message);
        }
    }
}

