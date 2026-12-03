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

    public class AuthenticationHelper : TagHelper
    {
        public LogUtil logUtil;
        public WeblisketSession weblisketSession;
        public String authenticated;
        public String sessionUserName;
        public UserRole role;
        public String timeout;
        public Object attemptsInteger;

        public void jfields_AuthenticationHelper()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(HashMap hashMap, PageContext pageContext) : this(hashMap, ((HttpServletRequest)(Object)(pageContext.getRequest())))
        {
        
        }
    

        public this(HashMap hashMap, HttpServletRequest httpServletRequest)
        {
            this.jfields_AuthenticationHelper();
        this.weblisketSession = new WeblisketSession(hashMap, httpServletRequest);
        this.getFormData();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATION))
        {
            this.logUtil.putF(this.outputSessionInfo(), this, this.commonStrings.CONSTRUCTOR);
        }
        }
    

        public void getFormData()
        {
        this.authenticated = this.weblisketSession.getAuthentication();
        this.sessionUserName = this.weblisketSession.getUserName();
        this.role = this.weblisketSession.getRole();
        this.attemptsInteger = this.weblisketSession.getAttempts();
        this.timeout = this.weblisketSession.getTimeout();
        }
    

        public virtual Object invalidateSession()
        {
        {
            this.weblisketSession.clear();
            return JR.boxInteger(TagSupport.EVAL_BODY_INCLUDE);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATIONERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "invalidateSession()", e);
            }
            return null;
        }
        }
    

        public virtual Object isSessionOld()
        {
        if (this.role != null)
        {
            int64 timeCreated = this.weblisketSession.getCreationTime();
            int64 sessionTimout = this.role.getSessionTimeout();
            Calendar calendar = Calendar.getInstance();
            int64 timeFirst = calendar.getTimeInMillis() - sessionTimout;
            if (timeFirst > timeCreated)
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATION))
                {
                    StringMaker stringBuffer = new StringMaker();
                    stringBuffer.append_("Session Is Old - Timeout: ");
                    stringBuffer.appendlong(sessionTimout);
                    stringBuffer.append_(" Eval: ");
                    stringBuffer.appendlong(timeFirst);
                    stringBuffer.append_(" > ");
                    stringBuffer.appendlong(timeCreated);
                    this.logUtil.putF(JR.toString(stringBuffer), this, "isSessionOld()");
                }
                return true;
            }
        }
        else
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATION))
            {
                this.logUtil.putF("Role Is Not In Session", this, "isSessionOld()");
            }
        }
        return this.isRarelyUsedSession();
        }
    

        public Object isRarelyUsedSession()
        {
        if (this.role != null)
        {
            int64 timeCreated = this.weblisketSession.getCreationTime();
            int64 lastAccess = this.weblisketSession.getLastAccessedTime();
            int64 inactivityAllowed = this.role.getSessionInactivityTimeout();
            Calendar calendar = Calendar.getInstance();
            int64 timeFirst = calendar.getTimeInMillis() - lastAccess;
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATION))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Session Is Rarely Used - Timeout: ");
                stringBuffer.appendlong(lastAccess);
                stringBuffer.append_(" Eval: ");
                stringBuffer.appendlong(timeFirst);
                stringBuffer.append_(" > ");
                stringBuffer.appendlong(inactivityAllowed);
                this.logUtil.putF(JR.toString(stringBuffer), this, "isRarelyUsedSession()");
            }
        }
        else
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATION))
            {
                this.logUtil.putF("Role Is Not In Session", this, "isRarelyUsedSession()");
            }
        }
        return false;
        }
    

        public virtual String validRole()
        {
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("Trying New login<p/>");
            return JR.toString(stringBuffer);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to set valid role";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATIONERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "validRole()", e);
            }
            return error;
        }
        }
    

        public virtual String invalidRole()
        {
        {
            this.weblisketSession.setAuthenticated(false);
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("Sorry your username and password is invalid on this page. ");
            stringBuffer.append_("Trying New login<p/>");
            return JR.toString(stringBuffer);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to set role invalid";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATIONERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "invalidRole()", e);
            }
            return error;
        }
        }
    

        public virtual bool isAuthenticated()
        {
        if (BooleanUtil.getInstance().getFromString(this.authenticated))
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual Object isAuthenticationSessionValid(BasicArrayList roles)
        {
        {
            if (this.role != null)
            {
                if (this.isAuthenticated())
                {
                    if (this.sessionUserName != null)
                    {
                        BasicUserRole basicUserRole = this.role.getBasicUserRole();
                        Object[] basicUserRoleArray = roles.toArray();
                        int32 size = ((int32)basicUserRoleArray.Count);
                        for (int32 index = 0; index < size; index++)
                        {
                            BasicUserRole mustBeOfRole = ((BasicUserRole)(Object)(basicUserRoleArray[index]));
                            if (JR.equals(basicUserRole, mustBeOfRole))
                            {
                                if (JR.equals(basicUserRole, UserRoleFactory.getInstance().CUSTOMER))
                                {
                                    UserEntityInterface userEntityInterface = UserEntityFactory.getInstance();
                                    UserInterface userInterface = userEntityInterface.getUser(this.sessionUserName);
                                    if (!(userInterface.isSessionValid().booleanValue()))
                                    {
                                        return false;
                                    }
                                }
                                return true;
                            }
                        }
                    }
                    return false;
                }
            }
            else
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATION))
                {
                    this.logUtil.putF("Role Is Not In Session", this, "isAuthenticationSessionValid()");
                }
            }
            return false;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATIONERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "isAuthenticatedSessionValid()", e);
            }
            return false;
        }
        }
    

        public virtual void nextAttempt()
        {
        if ((this.attemptsInteger != null) && (JR.intValue(this.attemptsInteger) > 0))
        {
            this.weblisketSession.setAttempts(JR.boxInteger(JR.intValue(this.attemptsInteger) + 1));
        }
        else
        {
            this.weblisketSession.setAttempts(JR.boxInteger(1));
        }
        }
    

        public virtual Object processIfNewLogin(String userName, String password)
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATIONERROR))
            {
                this.logUtil.putF(JR.cat("Starting: ", JR.str(userName)), this, "processIfNewLogin()");
            }
            if ((((userName != null) && (JString.compareTo(userName, StringUtil.getInstance().EMPTY_STRING) != 0)) && (password != null)) && (JString.compareTo(password, StringUtil.getInstance().EMPTY_STRING) != 0))
            {
                String login = null;
                UserEntityInterface userEntityInterface = UserEntityFactory.getInstance();
                login = userEntityInterface.login(userName, password);
                if (JString.compareTo(login, GLOBALS2.LOGINSUCCESS) == 0)
                {
                    UserInterface userInterface = userEntityInterface.getUser(userName);
                    if (userInterface.isSessionValid().booleanValue())
                    {
                        this.weblisketSession.setAttempts(JR.boxInteger(0));
                        return true;
                    }
                }
                this.nextAttempt();
                return false;
            }
            this.nextAttempt();
            return false;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATIONERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "processIfNewLogin()", e);
            }
            return false;
        }
        }
    

        public virtual Object processInvalidation()
        {
        {
            if (BooleanUtil.getInstance().getFromString(this.timeout))
            {
                this.invalidateSession();
                return true;
            }
            {
                this.weblisketSession.setTimeout(BooleanFactory.getInstance().TRUE_STRING);
                return false;
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATIONERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "processInvalidation()", e);
            }
            return false;
        }
        }
    

        public virtual String outputSessionInfo()
        {
        {
            Calendar calendar = Calendar.getInstance();
            int64 timeCreated = this.weblisketSession.getCreationTime();
            StringMaker stringBuffer = new StringMaker();
            int64 lastAccess = this.weblisketSession.getLastAccessedTime();
            stringBuffer.append_(JR.cat(JR.cat("Time Since Last Access: ", JR.str((calendar.getTimeInMillis() - lastAccess))), "<br/>\n"));
            if (this.role != null)
            {
                stringBuffer.append_("Auth: ");
                stringBuffer.append_(this.authenticated);
                stringBuffer.append_(" UserName: ");
                stringBuffer.append_(this.sessionUserName);
                stringBuffer.append_(" Role: ");
                stringBuffer.append_(JR.toString(this.role));
                stringBuffer.append_("<br/>\n");
                stringBuffer.append_("Time Left: ");
                stringBuffer.appendlong(((int64)((this.role.getSessionTimeout() - (calendar.getTimeInMillis() - timeCreated)))));
                stringBuffer.append_("<br/>\n");
                stringBuffer.append_("Inactivity Time Allowed: ");
                stringBuffer.appendlong(this.role.getSessionTimeout());
                stringBuffer.append_("<br/>\n");
                stringBuffer.append_("Inactivity Time Allowed: ");
                stringBuffer.appendlong(this.role.getSessionInactivityTimeout());
                stringBuffer.append_("<br/>\n");
            }
            else
            {
                stringBuffer.append_("Role Is Not Set<br/>\n");
            }
            return JR.toString(stringBuffer);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            return "Error";
        }
        }
    

        public virtual UserRole getRole()
        {
        return this.role;
        }
    }
}

