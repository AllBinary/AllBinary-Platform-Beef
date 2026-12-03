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

    public class TransformTag : TransformInfoTag
    {
        public LogUtil logUtil;

        public void jfields_TransformTag()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this() : base(new ViewHelperFactory())
        {
            this.jfields_TransformTag();
        
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
        }
    

        public this(TagHelperFactoryInterface tagHelperFactoryInterface) : base(tagHelperFactoryInterface)
        {
            this.jfields_TransformTag();
        
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
        }
    

        public virtual String view()
        {
        {
            String result = ((String)(Object)(JR.getClass(this.getHelper()).getMethod("view", null).invoke(this.getHelper(), null)));
            return result;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    

        public override int32 doStartTag()
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
            {
                this.logUtil.putF(JR.cat("Creating with: \n", JR.str(JR.toString(this.getPropertiesHashMap()))), this, this.tagStrings.DO_START_TAG);
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("ViewTag Start For: ");
                stringBuffer.append_(this.getName());
                stringBuffer.append_("\nViewFile: ");
                stringBuffer.append_(this.getObjectFile());
                this.logUtil.putF(JR.toString(stringBuffer), this, this.tagStrings.DO_START_TAG);
            }
            this.setHelper();
            this.pageContext.getOut().print(this.view());
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
            {
                this.logUtil.putF("Tag End", this, this.tagStrings.DO_START_TAG);
            }
            return TransformTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return TransformTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return TransformTag.SKIP_BODY;
        }
        }
    }
}

