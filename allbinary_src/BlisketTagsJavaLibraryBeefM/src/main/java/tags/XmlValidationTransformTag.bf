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

    public class XmlValidationTransformTag : TransformTag
    {
        public LogUtil logUtil;

        public void jfields_XmlValidationTransformTag()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_XmlValidationTransformTag();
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
    

        public override int32 doStartTag()
        {
        {
            this.setHelper();
            if (this.isValid())
            {
                base.doStartTag();
                return this.EVAL_BODY_INCLUDE;
            }
            else
            {
                base.doStartTag();
                return this.SKIP_BODY;
            }
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return XmlValidationTransformTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return XmlValidationTransformTag.SKIP_BODY;
        }
        }
    }
}

