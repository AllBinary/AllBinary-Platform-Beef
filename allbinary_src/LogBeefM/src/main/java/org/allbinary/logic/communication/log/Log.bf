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

    public class Log
    {
        public LogFormatUtil logFormatUtil;
        public String specialMessage;
        public Object anyType;
        public String functionName;
        public Object exception;

        public void jfields_Log()
        {
            this.logFormatUtil = LogFormatUtil.getInstance();
        }
    

        public this(String specialMessage, Object anyType, String functionName, Object exception)
        {
            this.jfields_Log();
        this.specialMessage = specialMessage;
        this.anyType = anyType;
        this.functionName = functionName;
        this.exception = exception;
        }
    

        public virtual String getSpecialMessage()
        {
        return this.specialMessage;
        }
    

        public virtual Object getObject()
        {
        return this.anyType;
        }
    

        public virtual String getFunctionName()
        {
        return this.functionName;
        }
    

        public virtual Object getThrowable()
        {
        return this.exception;
        }
    

        public override String toString()
        {
        String className = CommonStrings.getInstance().EMPTY;
        String clazz = JR.getClass(this.anyType);
        if (clazz != null)
        {
            className = clazz;
        }
        return this.logFormatUtil.get(className, this.functionName, this.specialMessage, this.exception);
        }
    }
}

