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

    public class EditValidationUserView : UserView, ValidationComponentInterface
    {
        public LogUtil logUtil;
        public String userName;

        public void jfields_EditValidationUserView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_EditValidationUserView();
        
        HttpServletRequest httpServletRequest = ((HttpServletRequest)(Object)(this.getPageContext().getRequest()));
        HashMap hashMap = new RequestParams(httpServletRequest).toHashMap();
        this.userName = new UserName(hashMap).get();
        }
    

        public virtual Object isValid()
        {
        {
            if (JR.same(UserName.getInstance().isValid(this.userName), true))
            {
                this.user = UserEntityFactory.getInstance().getUser(this.userName);
                if (this.user == null)
                {
                    return false;
                }
            }
            else
            {
                return false;
            }
            return this.user.isValid();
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
            if (JR.same(UserName.getInstance().isValid(this.userName), true))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF("User Name is valid", this, "validationInfo()");
                }
                this.user = UserEntityFactory.getInstance().getUser(this.userName);
                if (this.user == null)
                {
                    stringBuffer.append_("User does not exist.<br />");
                    return JR.toString(stringBuffer);
                }
            }
            else
            {
                stringBuffer.append_("User Name is not valid.<br />");
                return JR.toString(stringBuffer);
            }
            if (JR.same(this.user.isValid(), false))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF("User exists but is invalid - Probably manually modified", this, "validationInfo()");
                }
                stringBuffer.append_("User data is not valid - Please call administrator.<br />");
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

