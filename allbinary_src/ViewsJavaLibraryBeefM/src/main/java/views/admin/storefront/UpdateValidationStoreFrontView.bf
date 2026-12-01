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

    public class UpdateValidationStoreFrontView : StoreFrontComponent, ValidationComponentInterface
    {
        public LogUtil logUtil;

        public void jfields_UpdateValidationStoreFrontView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_UpdateValidationStoreFrontView();
        
        }
    

        public virtual Object isValid()
        {
        {
            Object valid = true;
            if (JR.same(this.newStoreFrontInterface.isValid(), false))
            {
                valid = false;
            }
            if (StoreFrontFactory.getInstance(this.newStoreFrontInterface.getName()) == null)
            {
                valid = false;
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
            if (JR.same(this.newStoreFrontInterface.isValid(), false))
            {
                stringBuffer.append_(this.newStoreFrontInterface.validationInfo());
            }
            if (StoreFrontFactory.getInstance(this.newStoreFrontInterface.getName()) == null)
            {
                stringBuffer.append_("Store does not exist<br>");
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
    

        public virtual Document toValidationInfoDoc()
        {
        return null;
        }
    

        public virtual Node toValidationInfoNode(Document document)
        {
        return null;
        }
    

        public override TransformInfoInterface getTransformInfoInterface()
        {
        return base.getTransformInfoInterface();
        }
    }
}

