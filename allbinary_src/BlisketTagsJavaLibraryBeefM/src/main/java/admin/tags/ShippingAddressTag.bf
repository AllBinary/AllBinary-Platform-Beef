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

    public class ShippingAddressTag : TableTag
    {
        public LogUtil logUtil;
        public String value;

        public void jfields_ShippingAddressTag()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_ShippingAddressTag();
        this.setTagHelperFactory(new ShippingAddressHelperFactory());
        this.setTagRequestHelperFactory(new ShippingAddressHelperFactory());
        }
    

        public virtual void setValue(String value)
        {
        this.value = value;
        }
    

        public String set()
        {
        {
            Object anyType = new ShippingAddressHelperFactory().getInstance(this.getPropertiesHashMap(), this.pageContext);
            String addressHelperClass = JR.getClass(anyType);
            Method method = addressHelperClass.getMethod("set", null);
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
            String error = "Failed to set Shipping Address";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "set()", e);
            }
            return error;
        }
        }
    

        public String setToBillingAddress()
        {
        {
            Object anyType = new ShippingAddressHelperFactory().getInstance(this.getPropertiesHashMap(), this.pageContext);
            String addressHelperClass = JR.getClass(anyType);
            Method method = addressHelperClass.getMethod("setToBillingAddress", null);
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
            String error = "Failed Setting Shipping address to Billing Address";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "setShippingAddressToBillingAddress()", e);
            }
            return error;
        }
        }
    

        public override int32 doStartTag()
        {
        {
            if (this.isEnabled())
            {
                if (this.getCommand() != null)
                {
                    if (JString.compareTo(this.getCommand(), ShippingAddressData.SELECT) == 0)
                    {
                        this.set();
                        return this.EVAL_BODY_INCLUDE;
                    }
                    else if (JString.compareTo(this.getCommand(), ShippingAddressData.SETTOBILLINGADDRESS) == 0)
                    {
                        this.setToBillingAddress();
                    }
                    else
                    {
                        return base.doStartTag();
                    }
                }
            }
            return ShippingAddressTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return ShippingAddressTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return ShippingAddressTag.SKIP_BODY;
        }
        }
    }
}

