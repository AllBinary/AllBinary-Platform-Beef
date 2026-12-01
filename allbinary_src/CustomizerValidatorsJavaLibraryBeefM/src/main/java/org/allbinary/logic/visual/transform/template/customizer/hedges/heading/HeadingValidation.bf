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

    public class HeadingValidation : Validation, DomNodeInterface
    {
        public LogUtil logUtil;
        public TitleValidation title;
        public LogoValidation logo;

        public void jfields_HeadingValidation()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_HeadingValidation();
        this.title = new TitleValidation();
        this.logo = new LogoValidation();
        }
    

        public this(Document document)
        {
            this.jfields_HeadingValidation();
        NodeList headingNodeList = document.getElementsByTagName(HeadingData.NAME);
        Node titleNode = DomSearchHelper.getNode(TitleData.getInstance().NAME, headingNodeList.item(0).getChildNodes());
        Node logoNode = DomSearchHelper.getNode(LogoData.getInstance().NAME, headingNodeList.item(0).getChildNodes());
        this.title = new TitleValidation(titleNode);
        this.logo = new LogoValidation(logoNode);
        }
    

        public this(HashMap hashMap)
        {
            this.jfields_HeadingValidation();
        this.getFormData(hashMap);
        }
    

        public virtual void getFormData(HashMap hashMap)
        {
        this.title = new TitleValidation(hashMap);
        this.logo = new LogoValidation(hashMap);
        }
    

        public override Object isValid()
        {
        {
            Object valid = true;
            Object titleValid = true;
            Object logoValid = true;
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.IS_VALID);
            }
            if (!(this.title.isValid().booleanValue()))
            {
                titleValid = false;
            }
            if (!(this.logo.isValid().booleanValue()))
            {
                logoValid = false;
            }
            else
            {
                this.logo.processLogoFile();
            }
            if ((!(JR.booleanValue(titleValid))) && (!(JR.booleanValue(logoValid))))
            {
                valid = false;
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("HeadingValidation: ", JR.str(valid)), this, this.commonStrings.IS_VALID);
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
            Object valid = true;
            Object titleValid = true;
            Object logoValid = true;
            StringMaker stringBuffer = new StringMaker();
            if (!(this.title.isValid().booleanValue()))
            {
                titleValid = false;
            }
            if (!(this.logo.isValid().booleanValue()))
            {
                logoValid = false;
            }
            if ((!(JR.booleanValue(titleValid))) && (!(JR.booleanValue(logoValid))))
            {
                valid = false;
            }
            if (!(JR.booleanValue(valid)))
            {
                stringBuffer.append_("Include a title and/or logo for the header.");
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
        Node node = document.createElement(HeadingData.NAME);
        node.appendChild(this.logo.toXmlNode(document));
        node.appendChild(this.title.toXmlNode(document));
        return node;
        }
    }
}

