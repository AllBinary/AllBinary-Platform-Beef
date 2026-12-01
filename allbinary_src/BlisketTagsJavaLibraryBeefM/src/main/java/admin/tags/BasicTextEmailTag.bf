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

    public class BasicTextEmailTag : CustomTagSupport
    {
        public LogUtil logUtil;
        public String subject;
        public String body;

        public void jfields_BasicTextEmailTag()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_BasicTextEmailTag();
        }
    

        public virtual void setSubject(String value)
        {
        this.subject = value;
        }
    

        public virtual void setBody(String value)
        {
        this.body = value;
        }
    

        public virtual String send()
        {
        {
            HashMap propertiesHashMap = StdUtil.getInstance().createHashMap();
            propertiesHashMap.put("Subject", this.subject);
            propertiesHashMap.put("Body", this.body);
            Object anyType = new BasicTextEmailHelperFactory().getInstance(propertiesHashMap, this.pageContext);
            Method method = JR.getClass(anyType).getMethod("send", null);
            method.invoke(anyType, null);
            return "Email Sent";
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to Send Email.";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "send()", e);
            }
            return error;
        }
        }
    

        public virtual int32 doStartTag()
        {
        {
            this.pageContext.getOut().print(this.send());
            return BasicTextEmailTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return BasicTextEmailTag.SKIP_BODY;
        }
        }
    }
}

