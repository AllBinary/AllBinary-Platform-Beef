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
// II
// Created By: Travis Berthelot
//  
namespace AllBinary
{

    public class MetasValidation : Validation, DomNodeInterface
    {
        public LogUtil logUtil;
        public StoreFrontInterface storeFrontInterface;
        public BasicArrayList metaValidationVector;

        public void jfields_MetasValidation()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(String storeName)
        {
            this.jfields_MetasValidation();
        this.storeFrontInterface = StoreFrontFactory.getInstance(storeName);
        this.metaValidationVector = new BasicArrayListD();
        String contentValue = JR.cat(JR.str(this.storeFrontInterface.getName()), " E-Commerce Site");
        MetaValidation keywordsMetaValidation = new MetaValidation(HtmlMetaAttributeDataFactory.getInstance().NAME, "Keywords", HtmlMetaAttributeValuesData.getInstance().KEYWORDS, contentValue);
        MetaValidation abstractMetaValidation = new MetaValidation(HtmlMetaAttributeDataFactory.getInstance().NAME, "Abstract", HtmlMetaAttributeValuesData.getInstance().ABSTRACT, contentValue);
        MetaValidation descriptionMetaValidation = new MetaValidation(HtmlMetaAttributeDataFactory.getInstance().NAME, "Description", HtmlMetaAttributeValuesData.getInstance().DESCRIPTION, contentValue);
        this.metaValidationVector.add(keywordsMetaValidation);
        this.metaValidationVector.add(abstractMetaValidation);
        this.metaValidationVector.add(descriptionMetaValidation);
        }
    

        public this(Document document)
        {
            this.jfields_MetasValidation();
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
        Node node = document.createElement(HtmlMetasData.getInstance().NAME);
        MetaValidation[] metaArray = ((MetaValidation[])(Object)(this.metaValidationVector.toArrayType(new MetaValidation[this.metaValidationVector.size()])));
        int32 size = ((int32)metaArray.Count);
        for (int32 i = 0; i < size; i++)
        {
            MetaValidation metaValidation = metaArray[i];
            node.appendChild(metaValidation.toXmlNode(document));
        }
        return node;
        }
    }
}

