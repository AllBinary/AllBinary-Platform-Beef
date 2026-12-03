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

    public class WorkFlowWrapper : WorkFlowInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public Object anyType;

        public void jfields_WorkFlowWrapper()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(Object anyType)
        {
            this.jfields_WorkFlowWrapper();
        this.anyType = anyType;
        }
    

        public virtual Object getWorkFlowObject()
        {
        return this.anyType;
        }
    

        public virtual String getName()
        {
        {
            String helperClass = JR.getClass(this.anyType);
            Method method = helperClass.getMethod("getName", null);
            String result = ((String)(Object)(method.invoke(this.anyType, null)));
            return result;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Reflection Exception";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getName()", e);
            }
            { JR.Throw(new JException(error)); return default; }
        }
        }
    

        public virtual String getStoreName()
        {
        {
            String helperClass = JR.getClass(this.anyType);
            Method method = helperClass.getMethod("getStoreName", null);
            String result = ((String)(Object)(method.invoke(this.anyType, null)));
            return result;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Reflection Exception";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getStoreName()", e);
            }
            { JR.Throw(new JException(error)); return default; }
        }
        }
    

        public virtual Object process()
        {
        {
            String helperClass = JR.getClass(this.anyType);
            Method method = helperClass.getMethod(this.commonStrings.PROCESS, null);
            Object result = ((Object)(method.invoke(this.anyType, null)));
            return result;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Reflection Exception";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
            }
            { JR.Throw(new JException(error)); return default; }
        }
        }
    }
}

