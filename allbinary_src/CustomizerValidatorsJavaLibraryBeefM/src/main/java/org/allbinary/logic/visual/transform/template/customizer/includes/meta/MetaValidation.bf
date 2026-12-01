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
// III
// Created By: Travis Berthelot
//  
namespace AllBinary
{

    public class MetaValidation : Validation, DomNodeInterface
    {
        public LogUtil logUtil;
        public String label;
        public String name;
        public String httpEquiv;
        public String content;

        public void jfields_MetaValidation()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(HtmlMetaAttributeData htmlMetaAttributeData, String label, String attributeValue, String contentValue)
        {
            this.jfields_MetaValidation();
        this.label = label;
        if (JR.equals(htmlMetaAttributeData, HtmlMetaAttributeDataFactory.getInstance().HTTP_EQUIV))
        {
            this.httpEquiv = attributeValue;
        }
        else if (JR.equals(htmlMetaAttributeData, HtmlMetaAttributeDataFactory.getInstance().NAME))
        {
            this.name = attributeValue;
        }
        this.content = contentValue;
        }
    

        public this(Document document)
        {
            this.jfields_MetaValidation();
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
    

        public virtual HashMap toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        HtmlMetaAttributeDataFactory htmlMetaAttributeDataFactory = HtmlMetaAttributeDataFactory.getInstance();
        hashMap.put(JString.toString(HtmlMetaData.getInstance().LABEL), this.label);
        hashMap.put(JR.toString(htmlMetaAttributeDataFactory.NAME), this.name);
        hashMap.put(JR.toString(htmlMetaAttributeDataFactory.HTTP_EQUIV), this.httpEquiv);
        hashMap.put(JR.toString(htmlMetaAttributeDataFactory.CONTENT), this.content);
        return hashMap;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        Node node = ModDomHelper.createNameValueNodes(document, JR.toString(HtmlMetaData.getInstance().NAME), this.toHashMap());
        return node;
        }
    }
}

