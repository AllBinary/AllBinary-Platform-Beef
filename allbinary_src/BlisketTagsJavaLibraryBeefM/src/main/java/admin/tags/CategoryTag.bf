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

    public class CategoryTag : TableTag
    {
        public LogUtil logUtil;
        public String xsl;

        public void jfields_CategoryTag()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_CategoryTag();
        this.setTagHelperFactory(new CategoryHelperFactory());
        this.setTagRequestHelperFactory(new CategoryRequestHelperFactory());
        }
    

        public virtual void setXsl(String value)
        {
        this.xsl = value;
        }
    

        public String viewCategory()
        {
        {
            Object anyType = new CategoryRequestHelperFactory().getInstance(this.getPropertiesHashMap(), this.pageContext);
            String helperClass = JR.getClass(anyType);
            Method method = helperClass.getMethod("viewCategory", null);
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
            String error = "Failed to view a Category";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "viewCategory()", e);
            }
            return error;
        }
        }
    

        public String viewCategories()
        {
        {
            Object anyType = new CategoryRequestHelperFactory().getInstance(this.getPropertiesHashMap(), this.pageContext);
            String helperClass = JR.getClass(anyType);
            Method method = helperClass.getMethod("viewCategories", null);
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
            String error = "Failed to view a Categories";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "viewCategories()", e);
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
                    this.getPropertiesHashMap().put(TransformInfoData.getInstance().TEMPLATEFILENAME, this.xsl);
                    if (JString.compareTo(this.getCommand(), CategoryData.getInstance().VIEW) == 0)
                    {
                        String output = this.viewCategory();
                        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT))
                        {
                            this.pageContext.getOut().print(output);
                        }
                    }
                    else if (JString.compareTo(this.getCommand(), CategoryData.getInstance().VIEW) == 0)
                    {
                        String output = this.viewCategories();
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
            return CategoryTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return CategoryTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return CategoryTag.SKIP_BODY;
        }
        }
    }
}

