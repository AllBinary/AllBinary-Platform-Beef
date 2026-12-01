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
        public String MESSAGE;
        public bool isFirstException;
        public TimeDelayHelper timeDelayHelper;
        public AbeClientInformationInterface abeClientInformation;
        public StringMaker stringBuffer;
        public static LogUtil instance;

        static this()
        {
            LogUtil.instance = new LogUtil();
        }

        public void jfields_LogUtil()
        {
            this.MESSAGE = "message";
            this.isFirstException = true;
            this.timeDelayHelper = new TimeDelayHelper(200000);
            this.stringBuffer = new StringMaker();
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
        }
    

        public virtual void putFS(String specialMessage, String className, String functionName)
        {
        }
    

        public virtual void put(String specialMessage, Object anyType, String functionName, Object exception)
        {
        if (exception != null)
        {
            if (JString.compareTo(JR.getClass(exception), "XmlRpcException") == 0)
            {
                return;
            }
            if (JString.compareTo(JR.getClass(exception), "IOException") == 0)
            {
                return;
            }
            if (this.isFirstException || this.timeDelayHelper.isTimeTNT())
            {
                String className = CommonStrings.getInstance().EMPTY;
                this.isFirstException = false;
                if ((anyType != null) && (JR.getClass(anyType) != null))
                {
                    className = JString.newString(JR.getClass(anyType));
                }
                String message = LogFormatUtil.getInstance().get(className, functionName, specialMessage, exception);
                {
                    JSystem.out_.println("Eeeek");
                    if (this.abeClientInformation == null)
                    {
                        { JR.Throw(new JRuntimeException()); return; }
                    }
                    ABHashtable hashtable = this.abeClientInformation.toHashtable();
                    this.stringBuffer.delete_(0, this.stringBuffer.length());
                    this.stringBuffer.append_(message);
                    this.stringBuffer.append_(CommonSeps.getInstance().SPACE);
                    this.stringBuffer.append_(SpecialMessageUtil.getInstance().get());
                    hashtable.put(this.MESSAGE, JR.toString(this.stringBuffer));
                    new XmlRpcRemoteLogClient(this.abeClientInformation).get(hashtable);
                }
                if (JR.jcatching)
                {
                    JThrowable e = (JThrowable)(JR.jcaught);
                    JSystem.out_.println("Exception");
                    e.printStackTrace();
                }
            }
        }
        }
    }
}

