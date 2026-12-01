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

    public class TitleValidation : TitleView, ValidationInterface
    {
        public LogUtil logUtil;

        public void jfields_TitleValidation()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this() : base()
        {
            this.jfields_TitleValidation();
        
        }
    

        public this(Node node) : base(node)
        {
            this.jfields_TitleValidation();
        
        }
    

        public this(HashMap hashMap) : base(hashMap)
        {
            this.jfields_TitleValidation();
        
        }
    

        public virtual Object isValid()
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF("TitleValidation", this, this.commonStrings.IS_VALID);
            }
            Object valid = true;
            if (!(StringValidationUtil.getInstance().isValidRequired(this.getTitle(), 1, TitleData.getInstance().MAXLEN)))
            {
                valid = false;
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("TitleValidation: ", JR.str(valid)), this, this.commonStrings.IS_VALID);
            }
            return valid;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put("Failed to validate form", this, this.commonStrings.IS_VALID, e);
            }
            return false;
        }
        }
    

        public virtual String validationInfo()
        {
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("Title is not valid.");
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
    

        public virtual Document toValidationInfoDoc()
        {
        return null;
        }
    

        public virtual Node toValidationInfoNode(Document document)
        {
        return null;
        }
    }
}

