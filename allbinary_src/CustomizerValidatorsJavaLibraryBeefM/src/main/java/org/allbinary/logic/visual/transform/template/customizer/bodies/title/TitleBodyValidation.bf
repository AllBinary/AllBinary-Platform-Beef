// Generated Code Do Not Modify
//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
// 
// By agreeing to this license you and any business entity you represent are
// legally bound to the AllBinary Open License Version 1 leIIgal agreement.
// 
// You may obtain the AllBinary Open License Version 1 legal agreement from
// AllBinary or the root directory of AllBinary's AllBinary Platform repository.
// 
// Created By: Travis Berthelot
//  
namespace AllBinary
{

    public class TitleBodyValidation : Validation, DomNodeInterface
    {
        public LogUtil logUtil;
        public String body;
        public TitleNotRequiredValidation titleValidation;

        public void jfields_TitleBodyValidation()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_TitleBodyValidation();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
        StringUtil stringUtil = StringUtil.getInstance();
        this.body = stringUtil.EMPTY_STRING;
        this.titleValidation = new TitleNotRequiredValidation();
        }
    

        public this(Document document)
        {
            this.jfields_TitleBodyValidation();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, "Constructor(document)");
        }
        NodeList nodeList = document.getElementsByTagName(BodyData.getInstance().NAME);
        for (int32 index = 0; index < nodeList.getLength(); index++)
        {
            Node aBodyNode = nodeList.item(index);
            Node aBodyValueNode = DomSearchHelper.getNode(DomData.VALUE, aBodyNode.getChildNodes());
            this.body = DomNodeHelper.getTextNodeValue(aBodyValueNode);
            Node titleNode = DomSearchHelper.getNode(TitleData.getInstance().NAME, aBodyNode.getChildNodes());
            this.titleValidation = new TitleNotRequiredValidation(titleNode);
            if (index > 1)
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF("To Many Body Nodes", this, this.commonStrings.CONSTRUCTOR);
                }
            }
        }
        }
    

        public this(HashMap hashMap)
        {
            this.jfields_TitleBodyValidation();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(this.commonStrings.START, this, "Constructor(hashmap)");
        }
        this.getFormData(hashMap);
        }
    

        public virtual void getFormData(HashMap hashMap)
        {
        this.body = ((String)(Object)(hashMap.get(BodyData.getInstance().NAME)));
        this.titleValidation = new TitleNotRequiredValidation(hashMap);
        }
    

        public override Object isValid()
        {
        {
            Object isValid = true;
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF("TitleBodyValidation", this, this.commonStrings.IS_VALID);
            }
            if (!(StringValidationUtil.getInstance().isValidNotRequired(this.body, BodyData.getInstance().MIN, AbSqlData.MAXBLOB)))
            {
                isValid = false;
            }
            if (!(this.titleValidation.isValid().booleanValue()))
            {
                isValid = false;
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("TitleBodyValidation: ", JR.str(isValid)), this, this.commonStrings.IS_VALID);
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
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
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
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("Title Body: ", JR.str(this.body)), this, "toXmlNode(document)");
        }
        Node node = ModDomHelper.createNameValueNodes(document, BodyData.getInstance().NAME, this.body);
        node.appendChild(this.titleValidation.toXmlNode(document));
        return node;
        }
    }
}

