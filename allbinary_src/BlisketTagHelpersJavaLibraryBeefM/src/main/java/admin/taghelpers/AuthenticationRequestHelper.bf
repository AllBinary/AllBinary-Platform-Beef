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

    public class AuthenticationRequestHelper : TagHelper
    {
        public LogUtil logUtil;
        public AbeClientInformationInterface abeClientInformation;
        public WeblisketSession weblisketSession;
        public HttpServletRequest request;

        public void jfields_AuthenticationRequestHelper()
        {
            this.logUtil = LogUtil.getInstance();
            this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance();
        }
    

        public this(HashMap hashMap, PageContext pageContext)
        {
            this.jfields_AuthenticationRequestHelper();
        this.weblisketSession = new WeblisketSession(hashMap, pageContext);
        this.request = ((HttpServletRequest)(Object)(pageContext.getRequest()));
        }
    

        public this(HashMap hashMap, HttpServletRequest httpServletRequest)
        {
            this.jfields_AuthenticationRequestHelper();
        this.weblisketSession = new WeblisketSession(hashMap, httpServletRequest);
        this.request = httpServletRequest;
        }
    

        public String generateNewPassword()
        {
        if ((this.weblisketSession != null) && (this.weblisketSession.getId() != null))
        {
            int32 startIndex = JString.length(this.weblisketSession.getId());
            if (startIndex >= 8)
            {
                return JString.substring(this.weblisketSession.getId(), startIndex - 8);
            }
            else
            {
                { JR.Throw(new JException("Error Generating New Password")); return default; }
            }
        }
        else
        {
            { JR.Throw(new JException("No Session Available For Generating New Password")); return default; }
        }
        }
    

        public virtual Object newPassword()
        {
        {
            String userName = this.request.getParameter(WeblisketSessionData.REMOVABLEUSERNAME);
            String email = this.request.getParameter(UserData.MAINEMAIL);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER))
            {
                this.logUtil.putF(JR.cat("Generating New Password For: ", JR.str(userName)), this, "newPassword()");
            }
            UserEntityInterface userEntityInterface = UserEntityFactory.getInstance();
            UserInterface userInterface = userEntityInterface.getUser(userName);
            if (JString.compareTo(userInterface.getMainEmail(), email) != 0)
            {
                if ((userInterface.getSecondaryEmail() != null) && (JString.compareTo(userInterface.getSecondaryEmail(), email) != 0))
                {
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER))
                    {
                        this.logUtil.putF("Requested Email Is Not In User Profile", this, "newPassword()");
                    }
                    return false;
                }
            }
            String newPassword = this.generateNewPassword();
            userInterface.setPassword(newPassword);
            HashMap newPasswordHashMap = userInterface.toPasswordHashMap();
            UserEntityFactory.getInstance().update(userName, newPasswordHashMap);
            new NewPasswordEmail(this.abeClientInformation, userInterface, newPassword).process();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER))
            {
                this.logUtil.putF(JR.cat("Generated New Password For: ", JR.str(userName)), this, "newPassword()");
            }
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "newPassword()", e);
            }
            return false;
        }
        }
    

        public virtual Object changePassword()
        {
        {
            String userName = this.request.getParameter(WeblisketSessionData.REMOVABLEUSERNAME);
            String passwordString = this.request.getParameter(WeblisketSessionData.REMOVABLEPASSWORD);
            String newPassword = this.request.getParameter(WeblisketSessionData.REMOVABLENEWPASSWORD);
            String newReenteredPassword = this.request.getParameter(WeblisketSessionData.REMOVABLEREENTERNEWPASSWORD);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER))
            {
                this.logUtil.putF(JR.cat("Changing Password For User: ", JR.str(userName)), this, "changePassword()");
            }
            Password password = new Password(newPassword);
            if (!(password.isValid().booleanValue()))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER))
                {
                    this.logUtil.putF("New Password Is Not Valid", this, "changePassword()");
                }
                return false;
            }
            if (JString.compareTo(newPassword, newReenteredPassword) != 0)
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER))
                {
                    this.logUtil.putF("New Password Fields Do Not Match", this, "changePassword()");
                }
                return false;
            }
            String sessionPassword = this.weblisketSession.getPassword();
            UserEntityInterface userEntityInterface = UserEntityFactory.getInstance();
            UserInterface userInterface = userEntityInterface.getUser(userName);
            String login = userEntityInterface.login(userName, passwordString);
            if (JString.compareTo(login, GLOBALS2.LOGINSUCCESS) == 0)
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER))
                {
                    this.logUtil.putF("Authentication Successful", this, "changePassword()");
                }
                HashMap newPasswordHashMap = password.toHashMap(null);
                UserEntityFactory.getInstance().update(userName, newPasswordHashMap);
                new NewPasswordEmail(this.abeClientInformation, userInterface, newPassword).process();
                return true;
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER))
            {
                this.logUtil.putF("Authentication Failed", this, "changePassword()");
            }
            return false;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR))
            {
                this.logUtil.put("Authentication Failed", this, "changePassword()", e);
            }
            return false;
        }
        }
    

        public virtual Object isRoleValid(String userName, String password, BasicArrayList roles)
        {
        {
            UserEntityInterface userEntityInterface = UserEntityFactory.getInstance();
            UserInterface userInterface = userEntityInterface.getUser(userName);
            if (userInterface.getRole() == null)
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER))
                {
                    this.logUtil.putF(JR.cat(JR.cat(JR.cat("Role is null: ", JR.str(userInterface.getRole())), " Valid Roles: "), JR.str(JR.toString(roles))), this, "isRoleValid()");
                }
                return false;
            }
            Object[] basicUserRoleArray = roles.toArray();
            int32 size = ((int32)basicUserRoleArray.Count);
            for (int32 index = 0; index < size; index++)
            {
                BasicUserRole nextRole = ((BasicUserRole)(Object)(basicUserRoleArray[index]));
                if (JR.equals(userInterface.getRole().getBasicUserRole(), nextRole))
                {
                    userInterface.validateSession(((WeblisketSessionInterface)(Object)(this.weblisketSession)));
                    this.request.removeAttribute(WeblisketSessionData.REMOVABLEUSERNAME);
                    this.request.removeAttribute(WeblisketSessionData.REMOVABLEPASSWORD);
                    return true;
                }
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Role is not valid: ");
                stringBuffer.append_(JR.toString(userInterface.getRole()));
                stringBuffer.append_(" Valid Roles: ");
                stringBuffer.append_(JR.toString(roles));
                this.logUtil.putF(JR.toString(stringBuffer), this, "isRoleValid()");
            }
            return false;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "isRoleValid()", e);
            }
            return false;
        }
        }
    }
}

