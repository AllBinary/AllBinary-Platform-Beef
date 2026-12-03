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

    public class StoreWorkFlowWrapper : WorkFlowWrapper
    {
        public LogUtil logUtil;

        public void jfields_StoreWorkFlowWrapper()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(Object anyType) : base(anyType)
        {
            this.jfields_StoreWorkFlowWrapper();
        
        }
    

        public override String getStoreName()
        {
        {
            String helperClass = JR.getClass(this.getWorkFlowObject());
            Method method = helperClass.getMethod("getStoreName", null);
            String result = ((String)(Object)(method.invoke(this.getWorkFlowObject(), null)));
            return result;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Reflection Exception";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, "getStoreName()", e);
            }
            { JR.Throw(new JException(error)); return default; }
        }
        }
    }
}

