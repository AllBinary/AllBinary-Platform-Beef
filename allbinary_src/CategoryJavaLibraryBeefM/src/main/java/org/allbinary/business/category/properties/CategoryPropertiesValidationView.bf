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

    public class CategoryPropertiesValidationView : CategoryPropertiesView, ValidationInterface
    {
        public LogUtil logUtil;

        public void jfields_CategoryPropertiesValidationView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(CategoryPropertiesInterface categoryPropertiesInterface) : base(categoryPropertiesInterface)
        {
            this.jfields_CategoryPropertiesValidationView();
        
        }
    

        public virtual Object isValid()
        {
        return this.categoryPropertiesInterface.isValid();
        }
    

        public virtual String validationInfo()
        {
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(this.categoryPropertiesInterface.validationInfo());
            return JR.toString(stringBuffer);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put("Failed to generate validation info error", this, "validationInfo()", e);
            }
            return "Error Validating Data";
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

