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

    public class StoreFrontsTag : TableTag
    {
        public LogUtil logUtil;

        public void jfields_StoreFrontsTag()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_StoreFrontsTag();
        this.setTagHelperFactory(new StoreFrontsHelperFactory());
        this.setTagRequestHelperFactory(new StoreFrontsRequestHelperFactory());
        }
    

        public String generateSelect()
        {
        {
            Object anyType = this.getTagHelperFactoryInterface().getInstance(this.getPropertiesHashMap(), this.pageContext);
            Method method = JR.getClass(anyType).getMethod("generateSelect", null);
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
            String error = "Failed to generate storefronts select";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "generateSelect()", e);
            }
            return error;
        }
        }
    

        public String install()
        {
        {
            Object anyType = this.getTagRequestHelperFactoryInterface().getInstance(this.getPropertiesHashMap(), this.pageContext);
            Method method = JR.getClass(anyType).getMethod("install", null);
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
            String error = "Failed to generate storefronts select";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "generateSelect()", e);
            }
            return error;
        }
        }
    

        public String sendStoreCreatedEmails()
        {
        {
            Object anyType = this.getTagRequestHelperFactoryInterface().getInstance(this.getPropertiesHashMap(), this.pageContext);
            Method method = JR.getClass(anyType).getMethod("sendStoreCreatedEmails", null);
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
            String error = "Failed to send email";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "sendStoreCreatedEmails()", e);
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
                    StoreFrontData storeFrontData = StoreFrontData.getInstance();
                    if (JString.compareTo(this.getCommand(), storeFrontData.SELECT) == 0)
                    {
                        this.pageContext.getOut().print(this.generateSelect());
                    }
                    else if (JString.compareTo(this.getCommand(), storeFrontData.INSTALL) == 0)
                    {
                        this.getPropertiesHashMap().put("current", this.getCurrent());
                        this.getPropertiesHashMap().put("total", this.getTotal());
                        if (this.getCurrent().intValue() == this.getTotal().intValue())
                        {
                            return TagSupport.EVAL_BODY_INCLUDE;
                        }
                        this.install();
                    }
                    else if (JString.compareTo(this.getCommand(), storeFrontData.INSTALL_COMPLETE) == 0)
                    {
                        this.sendStoreCreatedEmails();
                    }
                    else
                    {
                        return base.doStartTag();
                    }
                }
            }
            return StoreFrontsTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return StoreFrontsTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return StoreFrontsTag.SKIP_BODY;
        }
        }
    }
}

