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

    public class EditValidationView : UserView, ValidationComponentInterface
    {
        public LogUtil logUtil;

        public void jfields_EditValidationView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_EditValidationView();
        
        }
    

        public virtual Object isValid()
        {
        {
            if (JR.same(UserName.getInstance().isValid(this.getWeblisketSession().getUserName()), false))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF("Failed to validate username", this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            this.user = UserEntityFactory.getInstance().getUser(this.getWeblisketSession().getUserName());
            if (this.user == null)
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF("User does not exist", this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            if (JR.same(this.user.isValid(), false))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF("User exists but is invalid - Probably manually modified", this, this.commonStrings.IS_VALID);
                }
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
            if (JR.same(UserName.getInstance().isValid(this.getWeblisketSession().getUserName()), false))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF("Failed to validate username", this, "validationInfo()");
                }
                stringBuffer.append_("Session User Name is not valid - Your session data has been logged!");
            }
            if (this.user == null)
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF("User does not exist", this, this.commonStrings.IS_VALID);
                }
                stringBuffer.append_("User profile does not exist - Your session data has been logged!");
            }
            if (JR.same(this.user.isValid(), false))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF("User exists but is invalid - Probably manually modified", this, this.commonStrings.IS_VALID);
                }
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
    

        public override TransformInfoInterface getTransformInfoInterface()
        {
        return base.getTransformInfoInterface();
        }
    }
}

