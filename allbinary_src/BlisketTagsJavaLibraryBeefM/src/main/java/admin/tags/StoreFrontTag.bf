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

    public class StoreFrontTag : CustomTagSupport
    {
        public LogUtil logUtil;
        public String command;
        public String storeName;
        public HashMap propertiesHashMap;

        public void jfields_StoreFrontTag()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_StoreFrontTag();
        }
    

        public virtual void setCommand(String command)
        {
        this.command = command;
        }
    

        public virtual void setStoreName(String value)
        {
        this.storeName = value;
        }
    

        public String getCurrentLocation()
        {
        {
            Object anyType = new StoreFrontHelperFactory().getInstance(this.propertiesHashMap, this.pageContext);
            Method method = JR.getClass(anyType).getMethod("getCurrentLocation", null);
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
            String error = "Failed to retrieve current location";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getCurrentLocation()", e);
            }
            return error;
        }
        }
    

        public String getCurrentHomeLocation()
        {
        {
            Object anyType = new StoreFrontHelperFactory().getInstance(this.propertiesHashMap, this.pageContext);
            Method method = JR.getClass(anyType).getMethod("getCurrentHomeLocation", null);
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
            String error = "Failed to retrieve current home location";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getCurrentHomeLocation()", e);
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
                if (JString.compareTo(this.command, GLOBALS2.GETCURRENTLOCATION) == 0)
                {
                    this.pageContext.getOut().print(this.getCurrentLocation());
                }
                else if (JString.compareTo(this.command, GLOBALS2.GETCURRENTHOMELOCATION) == 0)
                {
                    this.pageContext.getOut().print(this.getCurrentHomeLocation());
                }
            }
            return StoreFrontTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return StoreFrontTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return StoreFrontTag.SKIP_BODY;
        }
        }
    }
}

