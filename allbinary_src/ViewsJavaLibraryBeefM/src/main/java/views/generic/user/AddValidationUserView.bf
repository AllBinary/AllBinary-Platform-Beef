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

    public class AddValidationUserView : HttpStoreComponentView, ValidationComponentInterface
    {
        public LogUtil logUtil;
        public UserInterface user;

        public void jfields_AddValidationUserView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_AddValidationUserView();
        
        this.user = NewUserFactory.getInstance(transformInfoInterface);
        }
    

        public virtual Object isValid()
        {
        {
            if (UserEntityFactory.getInstance().getUser(this.user.getUserName()) != null)
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF("User already in existance.", this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            if (JR.same(this.user.isValid(), false))
            {
                return false;
            }
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put("Failed to validate", this, this.commonStrings.IS_VALID, e);
            }
            return false;
        }
        }
    

        public virtual String validationInfo()
        {
        {
            StringMaker stringBuffer = new StringMaker();
            if (UserEntityFactory.getInstance().getUser(this.user.getUserName()) != null)
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF("User already exists", this, "validationInfo()");
                }
                stringBuffer.append_("The User Name you selected is already in use.<br/>  Please select another User Name.<br />");
            }
            if (JR.same(this.user.isValid(), false))
            {
                stringBuffer.append_(this.user.validationInfo());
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
            return "Error Getting Validation Info";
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
    

        public override String view()
        {
        return ValidationOnlyTempUtil.getInstance().view(this);
        }
    

        public override TransformInfoInterface getTransformInfoInterface()
        {
        return base.getTransformInfoInterface();
        }
    }
}

