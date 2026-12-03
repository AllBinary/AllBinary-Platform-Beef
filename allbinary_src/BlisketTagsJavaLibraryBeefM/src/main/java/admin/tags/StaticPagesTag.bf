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

    public class StaticPagesTag : TableTag
    {
        public LogUtil logUtil;
        public String xslFile;

        public void jfields_StaticPagesTag()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_StaticPagesTag();
        this.setTagHelperFactory(new StaticPagesHelperFactory());
        this.setTagRequestHelperFactory(new StaticPagesRequestHelperFactory());
        }
    

        public virtual void setXsl(String value)
        {
        this.xslFile = value;
        }
    

        public virtual String generateStaticPages()
        {
        {
            Object anyType = new StaticPagesRequestHelperFactory().getInstance(this.getPropertiesHashMap(), this.pageContext);
            String helperClass = JR.getClass(anyType);
            Method method = helperClass.getMethod("generateStaticPages", null);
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
            String error = "Failed to generate staticpages table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "generateStaticPages()", e);
            }
            return error;
        }
        }
    

        public virtual String makePublic()
        {
        {
            Object anyType = new StaticPagesRequestHelperFactory().getInstance(this.getPropertiesHashMap(), this.pageContext);
            String helperClass = JR.getClass(anyType);
            Method method = helperClass.getMethod("makePublic", null);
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
            String error = "Failed to makePublic";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "makePublic()", e);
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
                    if (JString.compareTo(this.getCommand(), SearchData.GENERATESTATICPAGES) == 0)
                    {
                        this.getPropertiesHashMap().put(TransformInfoData.getInstance().TEMPLATEFILENAME, this.xslFile);
                        String output = this.generateStaticPages();
                        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT))
                        {
                            this.pageContext.getOut().print(output);
                        }
                    }
                    else if (JString.compareTo(this.getCommand(), SearchData.MAKEPUBLIC) == 0)
                    {
                        String output = this.makePublic();
                        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT))
                        {
                            this.pageContext.getOut().print(output);
                        }
                    }
                    else
                    {
                        return base.doStartTag();
                    }
                }
            }
            return StaticPagesTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return StaticPagesTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return StaticPagesTag.SKIP_BODY;
        }
        }
    }
}

