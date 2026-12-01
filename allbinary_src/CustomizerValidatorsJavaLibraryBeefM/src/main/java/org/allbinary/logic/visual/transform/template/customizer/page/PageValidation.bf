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

    public class PageValidation : Validation, DomNodeInterface
    {
        public LogUtil logUtil;
        public TitleValidation title;

        public void jfields_PageValidation()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_PageValidation();
        this.title = new TitleValidation();
        }
    

        public this(Document document)
        {
            this.jfields_PageValidation();
        Node node = DomSearchHelper.getNode(TitleData.getInstance().NAME, document.getElementsByTagName(PageData.getInstance().NAME));
        this.title = new TitleValidation(node);
        }
    

        public this(HashMap hashMap)
        {
            this.jfields_PageValidation();
        this.getFormData(hashMap);
        }
    

        public virtual void getFormData(HashMap hashMap)
        {
        this.title = new TitleValidation(hashMap);
        }
    

        public override Object isValid()
        {
        {
            Object valid = true;
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF("PageValidation", this, this.commonStrings.IS_VALID);
            }
            if (!(this.title.isValid().booleanValue()))
            {
                valid = false;
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("PageValidation: ", JR.str(valid)), this, this.commonStrings.IS_VALID);
            }
            return valid;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put("Failed to validate form", this, this.commonStrings.IS_VALID, e);
            }
            return false;
        }
        }
    

        public override String validationInfo()
        {
        {
            StringMaker stringBuffer = new StringMaker();
            if (!(this.title.isValid().booleanValue()))
            {
                stringBuffer.append_(this.title.validationInfo());
            }
            return JR.toString(stringBuffer);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Validating Form";
        }
        }
    

        public override Document toValidationInfoDoc()
        {
        return null;
        }
    

        public override Node toValidationInfoNode(Document document)
        {
        return null;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        Node node = document.createElement(PageData.getInstance().NAME);
        node.appendChild(this.title.toXmlNode(document));
        return node;
        }
    }
}

