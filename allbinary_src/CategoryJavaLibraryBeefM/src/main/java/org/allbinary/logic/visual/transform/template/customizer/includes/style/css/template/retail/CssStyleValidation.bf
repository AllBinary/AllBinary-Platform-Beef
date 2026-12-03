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

    public class CssStyleValidation : Validation, DomNodeInterface
    {
        public LogUtil logUtil;
        public BasicArrayList cssStyleElementVector;

        public void jfields_CssStyleValidation()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_CssStyleValidation();
        this.cssStyleElementVector = new BasicArrayListD();
        }
    

        public this(Document document)
        {
            this.jfields_CssStyleValidation();
        this.cssStyleElementVector = StylesValidationFactory.getInstance().getInstance(document);
        }
    

        public this(HashMap hashMap)
        {
            this.jfields_CssStyleValidation();
        this.cssStyleElementVector = StylesValidationFactory.getInstance(hashMap);
        }
    

        public override Object isValid()
        {
        {
            Object isValid = true;
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.IS_VALID);
            }
            int32 size = this.cssStyleElementVector.size();
            for (int32 i = 0; i < size; i++)
            {
                ValidationInterface styleValidationInterface = ((ValidationInterface)(Object)(this.cssStyleElementVector.get(i)));
                if (!(styleValidationInterface.isValid().booleanValue()))
                {
                    isValid = false;
                }
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("End: ", JR.str(isValid)), this, this.commonStrings.IS_VALID);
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
        Node node = document.createElement(StylesData.getInstance().NAME);
        Node styleNode = document.createElement(StyleData.getInstance().NAME);
        node.appendChild(styleNode);
        int32 size = this.cssStyleElementVector.size();
        for (int32 i = 0; i < size; i++)
        {
            DomNodeInterface styleDomNodeInterface = ((DomNodeInterface)(Object)(this.cssStyleElementVector.get(i)));
            styleNode.appendChild(styleDomNodeInterface.toXmlNode(document));
        }
        return node;
        }
    }
}

