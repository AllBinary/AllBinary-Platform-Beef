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

    public class LogFormatUtil
    {
        public TimeStampUtil timeStampUtil;
        public CommonSeps commonSeps;
        public String NONE;
        public String LOG_ERROR;
        public String EMPTY;
        public String STACK_TRACE;
        public String TIME;
        public String CLASS_NAME;
        public String FUNCTION_CALL;
        public String SPECIAL_MESSAGE;
        public StringUtil stringUtil;
        public ExceptionUtil exceptionUtil;
        public NullUtil nullUtil;
        public static LogFormatUtil instance;

        static this()
        {
            LogFormatUtil.instance = new LogFormatUtil();
        }

        public void jfields_LogFormatUtil()
        {
            this.timeStampUtil = TimeStampUtil.getInstance();
            this.commonSeps = CommonSeps.getInstance();
            this.NONE = "None";
            this.LOG_ERROR = "\nLog-Error: ";
            this.EMPTY = "Empty";
            this.STACK_TRACE = "\nStack Trace: ";
            this.TIME = "Time: ";
            this.CLASS_NAME = this.commonSeps.SPACE;
            this.FUNCTION_CALL = CommonLabels.getInstance().COLON_SEP;
            this.SPECIAL_MESSAGE = "> ";
            this.stringUtil = StringUtil.getInstance();
            this.exceptionUtil = ExceptionUtil.getInstance();
            this.nullUtil = NullUtil.getInstance();
        }
    

        public static LogFormatUtil getInstance()
        {
        return LogFormatUtil.instance;
        }
    

        public this()
        {
            this.jfields_LogFormatUtil();
        }
    

        public virtual String get(String className, String functionName, String specialMessage, Object exception)
        {
        StringMaker stringBuffer = this.getF(className, functionName);
        stringBuffer.append_(this.getO(exception));
        stringBuffer.append_(this.SPECIAL_MESSAGE);
        stringBuffer.append_(specialMessage);
        stringBuffer.append_(this.commonSeps.NEW_LINE);
        return JR.toString(stringBuffer);
        }
    

        public virtual String getS(String className, String functionName, String specialMessage)
        {
        StringMaker stringBuffer = this.getF(className, functionName);
        stringBuffer.append_(this.SPECIAL_MESSAGE);
        stringBuffer.append_(specialMessage);
        stringBuffer.append_(this.commonSeps.NEW_LINE);
        return JR.toString(stringBuffer);
        }
    

        public StringMaker getF(String className, String functionName)
        {
            var functionName = functionName;
        if (functionName == null)
        {
            functionName = this.NONE;
        }
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.TIME);
        stringBuffer.append_(this.timeStampUtil.getAsString());
        stringBuffer.append_(this.CLASS_NAME);
        stringBuffer.append_(className);
        stringBuffer.append_(this.FUNCTION_CALL);
        stringBuffer.append_(functionName);
        return stringBuffer;
        }
    

        public virtual String getO(Object exception)
        {
        if (!JR.same(exception, this.nullUtil.NULL_OBJECT))
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(this.LOG_ERROR);
            String exceptionAsString = JR.toString(exception);
            if (exceptionAsString != null)
            {
                stringBuffer.append_(exceptionAsString);
            }
            else
            {
                stringBuffer.append_(this.EMPTY);
            }
            stringBuffer.append_(this.STACK_TRACE);
            if (!JR.same(exception, this.nullUtil.NULL_OBJECT))
            {
                stringBuffer.append_(this.exceptionUtil.getStackTrace(((JThrowable)(Object)(exception))));
            }
            else
            {
                stringBuffer.append_(this.stringUtil.NULL_STRING);
            }
            return JR.toString(stringBuffer);
        }
        else
        {
            return StringUtil.getInstance().EMPTY_STRING;
        }
        }
    }
}

