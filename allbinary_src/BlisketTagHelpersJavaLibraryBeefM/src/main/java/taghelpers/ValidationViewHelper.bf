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

    public class ValidationViewHelper : ViewHelper, ValidationComponentInterface
    {
        public LogUtil logUtil;
        public ValidationComponentInterface viewInterface;

        public void jfields_ValidationViewHelper()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(HashMap hashMap, PageContext pageContext) : base(hashMap, pageContext)
        {
            this.jfields_ValidationViewHelper();
        
        this.viewInterface = ((ValidationComponentInterface)(Object)(this.getViewObject()));
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER))
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
        }
    

        public virtual Object isValid()
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER))
            {
                this.logUtil.putF("Started", this, this.commonStrings.IS_VALID);
            }
            return this.viewInterface.isValid();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.IS_VALID, e);
            }
            return false;
        }
        }
    

        public virtual String validationInfo()
        {
        {
            return this.viewInterface.validationInfo();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "validationInfo()", e);
            }
            return "Unknown Validation Error";
        }
        }
    

        public virtual Document toValidationInfoDoc()
        {
        {
            return this.viewInterface.toValidationInfoDoc();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "toValidationInfoDoc()", e);
            }
            return null;
        }
        }
    

        public virtual Node toValidationInfoNode(Document document)
        {
        {
            return this.viewInterface.toValidationInfoNode(document);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "toValidationInfoNode()", e);
            }
            return null;
        }
        }
    }
}

