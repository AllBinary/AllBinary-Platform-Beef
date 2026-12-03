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

    public class OrderTag : CustomTagSupport
    {
        public LogUtil logUtil;
        public String command;
        public String storeName;
        public HashMap propertiesHashMap;

        public void jfields_OrderTag()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_OrderTag();
        }
    

        public virtual void setCommand(String command)
        {
        this.command = command;
        }
    

        public virtual void setStoreName(String value)
        {
        this.storeName = value;
        }
    

        public String process()
        {
        {
            Object anyType = new OrderHelperFactory().getInstance(this.propertiesHashMap, this.pageContext);
            String helperClass = JR.getClass(anyType);
            Method method = helperClass.getMethod(this.commonStrings.PROCESS, null);
            String result = ((String)(Object)(method.invoke(anyType, null)));
            return result;
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to Process Order: ";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
            }
            return error;
        }
        }
    

        public Object setPaymentGateway()
        {
        {
            Object anyType = new OrderHelperFactory().getInstance(this.propertiesHashMap, this.pageContext);
            String addressHelperClass = JR.getClass(anyType);
            Method method = addressHelperClass.getMethod("setPaymentGateway", null);
            Object result = ((Object)(method.invoke(anyType, null)));
            return result;
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to setPaymentGateway for Order";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "setPaymentGateway()", e);
            }
            return false;
        }
        }
    

        public virtual int32 doStartTag()
        {
        {
            if (this.command != null)
            {
                this.propertiesHashMap = StdUtil.getInstance().createHashMap();
                this.propertiesHashMap.put(StoreFrontData.getInstance().NAME, this.storeName);
                if (JString.compareTo(this.command, GLOBALS2.PROCESS) == 0)
                {
                    this.process();
                }
                else if (JString.compareTo(this.command, JR.toString(PaymentGatewayData.NAME)) == 0)
                {
                    if (JR.same(this.setPaymentGateway(), true))
                    {
                        return TagSupport.EVAL_BODY_INCLUDE;
                    }
                }
            }
            return TagSupport.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return OrderTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return OrderTag.SKIP_BODY;
        }
        }
    }
}

