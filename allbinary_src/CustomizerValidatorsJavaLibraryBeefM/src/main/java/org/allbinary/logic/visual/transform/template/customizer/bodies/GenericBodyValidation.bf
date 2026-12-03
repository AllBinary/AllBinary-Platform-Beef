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

    public class GenericBodyValidation : Validation, DomNodeInterface
    {
        public LogUtil logUtil;
        public String body;

        public void jfields_GenericBodyValidation()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_GenericBodyValidation();
        this.body = StringUtil.getInstance().EMPTY_STRING;
        }
    

        public this(Document document)
        {
            this.jfields_GenericBodyValidation();
        NodeList nodeList = document.getElementsByTagName(BodyData.getInstance().NAME);
        for (int32 index = 0; index < nodeList.getLength(); index++)
        {
            Node aBodyNode = nodeList.item(index);
            Node aBodyValueNode = DomSearchHelper.getNode(DomData.VALUE, aBodyNode.getChildNodes());
            this.body = DomNodeHelper.getTextNodeValue(aBodyValueNode);
        }
        }
    

        public this(HashMap hashMap)
        {
            this.jfields_GenericBodyValidation();
        this.getFormData(hashMap);
        }
    

        public virtual void getFormData(HashMap hashMap)
        {
        this.body = ((String)(Object)(hashMap.get(BodyData.getInstance().NAME)));
        }
    

        public override Object isValid()
        {
        {
            Object isValid = true;
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.IS_VALID);
            }
            if (!(StringValidationUtil.getInstance().isValidNotRequired(this.body, BodyData.getInstance().MIN, AbSqlData.MAXBLOB)))
            {
                isValid = false;
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("BodyValidation: ", JR.str(isValid)), this, this.commonStrings.IS_VALID);
            }
            return isValid;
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
            {
                stringBuffer.append_("Error: Data submitted is < ");
                stringBuffer.appendint(BodyData.getInstance().MIN);
                stringBuffer.append_(" or > ");
                stringBuffer.appendint(AbSqlData.MAXBLOB);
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
        Node node = ModDomHelper.createNameValueNodes(document, BodyData.getInstance().NAME, this.body);
        return node;
        }
    }
}

