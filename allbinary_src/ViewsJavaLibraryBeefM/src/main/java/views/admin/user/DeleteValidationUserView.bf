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

    public class DeleteValidationUserView : UserView, ValidationComponentInterface
    {
        public LogUtil logUtil;
        public String userName;

        public void jfields_DeleteValidationUserView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_DeleteValidationUserView();
        
        HttpServletRequest httpServletRequest = ((HttpServletRequest)(Object)(this.getPageContext().getRequest()));
        HashMap hashMap = new RequestParams(httpServletRequest).toHashMap();
        this.userName = new UserName(hashMap).get();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("User Name: ", JR.str(this.userName)), this, this.commonStrings.CONSTRUCTOR);
        }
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
            return true;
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
                this.user = UserEntityFactory.getInstance().getUser(this.userName);
                if (this.user == null)
                {
                    stringBuffer.append_("User does not exist.<br />");
                }
            }
            else
            {
                stringBuffer.append_("User Name is not valid.<br />");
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

