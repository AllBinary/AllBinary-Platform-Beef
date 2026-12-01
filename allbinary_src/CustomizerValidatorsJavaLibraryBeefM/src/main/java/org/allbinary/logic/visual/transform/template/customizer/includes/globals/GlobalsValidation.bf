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

    public class GlobalsValidation : Validation, DomNodeInterface
    {
        public LogUtil logUtil;
        public StoreFrontInterface storeFrontInterface;

        public void jfields_GlobalsValidation()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(String storeName)
        {
            this.jfields_GlobalsValidation();
        this.storeFrontInterface = StoreFrontFactory.getInstance(storeName);
        }
    

        public this(Document document)
        {
            this.jfields_GlobalsValidation();
        { JR.Throw(new JException(CommonStrings.getInstance().NOT_IMPLEMENTED)); return; }
        }
    

        public override Object isValid()
        {
        {
            Object valid = true;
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
        Node node = document.createElement(GlobalsData.NAME);
        node.appendChild(new StoreFrontView(this.storeFrontInterface).toXmlNode(document));
        return node;
        }
    }
}

