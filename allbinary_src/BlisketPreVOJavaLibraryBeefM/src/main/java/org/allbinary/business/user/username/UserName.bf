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

    public class UserName
    {
        public LogUtil logUtil;
        public String userName;
        public static UserName instance;

        static this()
        {
            UserName.instance = new UserName();
        }

        public void jfields_UserName()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static UserName getInstance()
        {
        return UserName.instance;
        }
    

        public this()
        {
            this.jfields_UserName();
        }
    

        public this(HashMap hashMap)
        {
            this.jfields_UserName();
        this.userName = ((String)(Object)(hashMap.get(UserData.USERNAME)));
        }
    

        public virtual Object isValid()
        {
        {
            return this.isValid(this.userName);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put("Failed to validate form", this, "isUserNameValid()", e);
            }
            return false;
        }
        }
    

        public virtual String get()
        {
        return this.userName;
        }
    

        public virtual Object isValid(String aUserName)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        {
            BooleanFactory booleanFactory = BooleanFactory.getInstance();
            Object valid = booleanFactory.TRUE;
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VALIDATION))
            {
                this.logUtil.putF(JR.cat("UserName: ", JR.str(aUserName)), this, commonStrings.IS_VALID);
            }
            if (!(StringValidationUtil.getInstance().isValidRequired(aUserName, 5, UserData.MAXLEN)))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VALIDATION))
                {
                    this.logUtil.putF("UserName is invalid", this, commonStrings.IS_VALID);
                }
                valid = booleanFactory.FALSE;
            }
            return valid;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put("Failed to validate form", this, commonStrings.IS_VALID, e);
            }
            return false;
        }
        }
    

        public static String getValidationInfo(String aUserName)
        {
        if (!(StringValidationUtil.getInstance().isValidRequired(aUserName, 5, UserData.MAXLEN)))
        {
            return "Please enter a User Name with more than 5 characters.<br/>";
        }
        return StringUtil.getInstance().EMPTY_STRING;
        }
    }
}

