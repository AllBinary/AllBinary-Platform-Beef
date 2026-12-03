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

    public class ShippingTag : CustomTagSupport
    {
        public LogUtil logUtil;
        public String command;
        public String storeName;
        public HashMap propertiesHashMap;

        public void jfields_ShippingTag()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_ShippingTag();
        }
    

        public virtual void setCommand(String command)
        {
        this.command = command;
        }
    

        public virtual void setStoreName(String value)
        {
        this.storeName = value;
        }
    

        public String setShippingType()
        {
        {
            Object anyType = new ShippingHelperFactory().getInstance(this.propertiesHashMap, this.pageContext);
            String addressHelperClass = JR.getClass(anyType);
            Method method = addressHelperClass.getMethod("setShippingType", null);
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
            String error = "Failed to view Shipping Type";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "setShippingType()", e);
            }
            return error;
        }
        }
    

        public virtual int32 doStartTag()
        {
        {
            if (this.command != null)
            {
                this.propertiesHashMap = StdUtil.getInstance().createHashMap();
                this.propertiesHashMap.put(StoreFrontData.getInstance().NAME, this.storeName);
                if (JString.compareTo(this.command, GLOBALS2.SETSHIPPINGTYPE) == 0)
                {
                    this.setShippingType();
                }
            }
            return ShippingTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return ShippingTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return ShippingTag.SKIP_BODY;
        }
        }
    }
}

