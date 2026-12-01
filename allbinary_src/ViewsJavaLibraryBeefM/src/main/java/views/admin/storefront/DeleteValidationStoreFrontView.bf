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

    public class DeleteValidationStoreFrontView : StoreFrontComponent, ValidationComponentInterface
    {
        public LogUtil logUtil;

        public void jfields_DeleteValidationStoreFrontView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_DeleteValidationStoreFrontView();
        
        }
    

        public virtual Object isValid()
        {
        {
            Object valid = true;
            if (JR.same(this.newStoreFrontInterface.isNameValid(), false))
            {
                valid = false;
            }
            if (StoreFrontFactory.getInstance(this.newStoreFrontInterface.getName()) == null)
            {
                valid = false;
            }
            this.newStoreFrontInterface = StoreFrontFactory.getInstance(this.newStoreFrontInterface.getName());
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
            if (JR.same(this.newStoreFrontInterface.isNameValid(), false))
            {
                stringBuffer.append_(this.newStoreFrontInterface.nameValidationInfo());
            }
            if (StoreFrontFactory.getInstance(this.newStoreFrontInterface.getName()) == null)
            {
                stringBuffer.append_(JR.cat(JR.str(this.newStoreFrontInterface), " does not exist.<br>"));
            }
            return "Unkown Error";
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

