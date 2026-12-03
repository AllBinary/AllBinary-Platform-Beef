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

    public class InsertHeaderValidationView : TopBarView, ValidationComponentInterface
    {
        public LogUtil logUtil;
        public String LOGOPATH;

        public void jfields_InsertHeaderValidationView()
        {
            this.logUtil = LogUtil.getInstance();
            this.LOGOPATH = "logo/";
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_InsertHeaderValidationView();
        
        HashMap multipartRequestHashMap = new MultipartRequestParams(this.getPageContext()).toHashMap();
        StoreFrontInterface storeFrontInterface = StoreFrontFactory.getInstance(this.getWeblisketSession().getStoreName());
        String fullPath = JR.cat(JR.cat(JR.str(URLGLOBALS.getWebappPath()), JR.str(storeFrontInterface.getCurrentHostNamePath())), JR.str(this.LOGOPATH));
        multipartRequestHashMap.put(LogoData.getInstance().IMAGEPATH, fullPath);
        this.heading = new HeadingValidation(multipartRequestHashMap);
        }
    

        public override Document toXmlDoc()
        {
        return null;
        }
    

        public virtual Object isValid()
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF("topbarValidation", this, this.commonStrings.IS_VALID);
            }
            Object isValid = this.heading.isValid();
            if (JR.same(isValid, true))
            {
                CustomizerUtil.getInstance().insert(this.getTransformInfoInterface(), ((DomNodeInterface)(Object)(this)));
            }
            return isValid;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put("Failed to validate", this, this.commonStrings.IS_VALID, e);
            }
            return false;
        }
        }
    

        public virtual String validationInfo()
        {
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(this.heading.validationInfo());
            return JR.toString(stringBuffer);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Getting Validation Info";
        }
        }
    

        public virtual Document toValidationInfoDoc()
        {
        return null;
        }
    

        public virtual Node toValidationInfoNode(Document document)
        {
        return null;
        }
    

        public override TransformInfoInterface getTransformInfoInterface()
        {
        return base.getTransformInfoInterface();
        }
    }
}

