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

    public class ValidationTransformTag : TransformTag
    {
        public LogUtil logUtil;
        public String xslFile;
        public bool logic;

        public void jfields_ValidationTransformTag()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this() : base(new ValidatedViewHelperFactory())
        {
            this.jfields_ValidationTransformTag();
        
        this.logic = true;
        }
    

        public virtual void setXsl(String value)
        {
        this.xslFile = value;
        this.setTemplateFile(this.xslFile);
        }
    

        public virtual void setLogic(bool logic)
        {
        this.logic = logic;
        }
    

        public bool isValid()
        {
        {
            String helperClass = JR.getClass(this.getHelper());
            Method method = helperClass.getMethod(this.commonStrings.IS_VALID, null);
            Object result = ((Object)(method.invoke(this.getHelper(), null)));
            return JR.booleanValue(result);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.IS_VALID, e);
            }
            { JR.Throw(e); return default; }
        }
        }
    

        public String validationInfo()
        {
        {
            String addressHelperClass = JR.getClass(this.getHelper());
            Method method = addressHelperClass.getMethod("validationInfo", null);
            String result = ((String)(Object)(method.invoke(this.getHelper(), null)));
            return result;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "validationInfo()", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    

        public override int32 doStartTag()
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
            {
                StringMaker stringBuffer = new StringMaker();
                HttpServletRequest request = ((HttpServletRequest)(Object)(this.pageContext.getRequest()));
                stringBuffer.append_("ValidationViewTag Start For: ");
                stringBuffer.append_(this.getName());
                stringBuffer.append_("\nView FIle: ");
                stringBuffer.append_(this.getObjectFile());
                stringBuffer.append_("\nRequest URI: ");
                stringBuffer.append_(request.getRequestURI());
                this.logUtil.putF(JR.toString(stringBuffer), this, this.tagStrings.DO_START_TAG);
            }
            this.setHelper();
            if (this.isValid())
            {
                base.doStartTag();
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
                {
                    StringMaker stringBuffer = new StringMaker();
                    stringBuffer.append_("View File: ");
                    stringBuffer.append_(this.getObjectFile());
                    stringBuffer.append_("\nLogic includes body if true=");
                    stringBuffer.appendboolean(this.logic);
                    this.logUtil.putF(JR.toString(stringBuffer), this, this.tagStrings.DO_START_TAG);
                }
                if (this.logic)
                {
                    return ValidationTransformTag.EVAL_BODY_INCLUDE;
                }
                else
                {
                    return ValidationTransformTag.SKIP_BODY;
                }
            }
            else
            {
                this.pageContext.getOut().print(this.validationInfo());
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
                {
                    StringMaker stringBuffer = new StringMaker();
                    stringBuffer.append_("View File: ");
                    stringBuffer.append_(this.getObjectFile());
                    stringBuffer.append_("\nisValid()=false");
                    stringBuffer.append_("\nLogic skips body if true=");
                    stringBuffer.appendboolean(this.logic);
                    this.logUtil.putF(JR.toString(stringBuffer), this, this.tagStrings.DO_START_TAG);
                }
                if (this.logic)
                {
                    return ValidationTransformTag.SKIP_BODY;
                }
                else
                {
                    return ValidationTransformTag.EVAL_BODY_INCLUDE;
                }
            }
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return ValidationTransformTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return ValidationTransformTag.SKIP_BODY;
        }
        }
    

        public override int32 doEndTag()
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
        {
            this.logUtil.putF("Tag Ended", this, "doEndTag");
        }
        this.logic = true;
        return base.doEndTag();
        }
    }
}

