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

    public class QuoteRequestTag : TableTag
    {
        public LogUtil logUtil;
        public String storeName;

        public void jfields_QuoteRequestTag()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_QuoteRequestTag();
        this.setTagHelperFactory(new QuoteHelperFactory());
        this.setTagRequestHelperFactory(new QuoteRequestHelperFactory());
        }
    

        public virtual void setStoreName(String storeName)
        {
        this.storeName = storeName;
        }
    

        public String email()
        {
        {
            Object anyType = new QuoteHelperFactory().getInstance(this.getPropertiesHashMap(), this.pageContext);
            String helperClass = JR.getClass(anyType);
            Method method = helperClass.getMethod("email", null);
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
            String error = "Failed to send QuoteRequest emails";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "sendEmail()", e);
            }
            return error;
        }
        }
    

        public override int32 doStartTag()
        {
        {
            if (this.getCommand() != null)
            {
                this.getPropertiesHashMap().put(StoreFrontData.getInstance().NAME, this.storeName);
                if (JString.compareTo(this.getCommand(), "EMAIL") == 0)
                {
                    this.email();
                    return this.EVAL_BODY_INCLUDE;
                }
                else
                {
                    return base.doStartTag();
                }
            }
            return QuoteRequestTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return QuoteRequestTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return QuoteRequestTag.SKIP_BODY;
        }
        }
    }
}

