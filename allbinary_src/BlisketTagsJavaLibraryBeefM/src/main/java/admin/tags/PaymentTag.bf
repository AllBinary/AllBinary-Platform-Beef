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

    public class PaymentTag : TableTag
    {
        public LogUtil logUtil;
        public String storeName;
        public HashMap propertiesHashMap;

        public void jfields_PaymentTag()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_PaymentTag();
        this.setTagHelperFactory(new PaymentHelperFactory());
        this.setTagRequestHelperFactory(new PaymentHelperFactory());
        }
    

        public virtual void setStoreName(String value)
        {
        this.storeName = value;
        }
    

        public String select()
        {
        {
            Object anyType = new PaymentHelperFactory().getInstance(this.getPropertiesHashMap(), this.pageContext);
            String addressHelperClass = JR.getClass(anyType);
            Method method = addressHelperClass.getMethod("select", null);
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
            String error = "Failed to select Payment";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "selectPayment()", e);
            }
            return error;
        }
        }
    

        public override int32 doStartTag()
        {
        {
            if (this.isEnabled())
            {
                this.propertiesHashMap = StdUtil.getInstance().createHashMap();
                this.propertiesHashMap.put(StoreFrontData.getInstance().NAME, this.storeName);
                if (this.getCommand() != null)
                {
                    if (JString.compareTo(this.getCommand(), PaymentData.SELECT) == 0)
                    {
                        String output = this.select();
                        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT))
                        {
                            this.pageContext.getOut().print(JR.cat(JR.str(output), "<br />"));
                        }
                        return this.EVAL_BODY_INCLUDE;
                    }
                    else
                    {
                        return base.doStartTag();
                    }
                }
            }
            return PaymentTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return PaymentTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return PaymentTag.SKIP_BODY;
        }
        }
    }
}

