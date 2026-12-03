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

    public class FileAuthenticationTag : CustomTagSupport
    {
        public LogUtil logUtil;
        public Object attemptsInteger;
        public BasicWeblisketSession weblisketSession;
        public HttpServletRequest request;
        public String command;
        public String userName;
        public String password;
        public String newPassword;
        public String authenticated;
        public String sessionUserName;
        public BasicUserRole role;
        public String timeout;
        public BasicArrayList roles;

        public void jfields_FileAuthenticationTag()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_FileAuthenticationTag();
        }
    

        public virtual void setCommand(String command)
        {
        this.command = command;
        }
    

        public virtual void setUserName(String userName)
        {
        this.userName = userName;
        }
    

        public virtual void setPassword(String value)
        {
        this.password = value;
        }
    

        public virtual void setNewPassword(String value)
        {
        this.newPassword = value;
        }
    

        public virtual void setRoles(BasicArrayList values)
        {
        this.roles = values;
        }
    

        public void makeSessionValid(BasicUserRole storedRole, String userName)
        {
        this.weblisketSession.setAuthenticated();
        this.weblisketSession.setRole(storedRole);
        this.weblisketSession.setUserName(userName);
        this.request.removeAttribute(WeblisketSessionData.REMOVABLEUSERNAME);
        this.request.removeAttribute(WeblisketSessionData.REMOVABLEPASSWORD);
        }
    

        public void getFormData()
        {
        this.authenticated = this.weblisketSession.getAuthentication();
        this.sessionUserName = this.weblisketSession.getUserName();
        this.role = this.weblisketSession.getRole();
        this.attemptsInteger = this.weblisketSession.getAttempts();
        this.timeout = this.weblisketSession.getTimeout();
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
    

        public bool changePassword()
        {
        {
            String userName = this.request.getParameter(WeblisketSessionData.REMOVABLEUSERNAME);
            String password = this.request.getParameter(WeblisketSessionData.REMOVABLEPASSWORD);
            String newPassword = this.request.getParameter(WeblisketSessionData.REMOVABLENEWPASSWORD);
            String newReenteredPassword = this.request.getParameter(WeblisketSessionData.REMOVABLEREENTERNEWPASSWORD);
            if (JString.compareTo(newPassword, newReenteredPassword) != 0)
            {
                return false;
            }
            InstallerInfo installerInfo = new InstallerInfo();
            if (installerInfo.isValid(userName, password))
            {
                installerInfo.setPassword(newPassword);
                installerInfo.write();
                this.weblisketSession.setUserName(userName);
                this.weblisketSession.setPassword(newPassword);
                return true;
            }
            return false;
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "invalidateSession()", e);
            }
            return false;
        }
        }
    

        public int32 invalidateSession()
        {
        {
            this.weblisketSession.clear();
            return JR.intValue(JR.boxInteger(TagSupport.EVAL_BODY_INCLUDE));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "invalidateSession()", e);
            }
            return TagSupport.SKIP_BODY;
        }
        }
    

        public bool isSessionOld()
        {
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
                    return true.booleanValue();
                }
            }
            else
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATION))
                {
                    this.logUtil.putF("Role Is Not In Session", this, "isSessionOld()");
                }
            }
            return JR.booleanValue(this.isRarelyUsedSession());
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "isSessionOld()", e);
            }
            return false;
        }
        }
    

        public Object isRarelyUsedSession()
        {
        if (this.role != null)
        {
            int64 timeCreated = this.weblisketSession.getCreationTime();
            int64 lastAccess = this.weblisketSession.getLastAccessedTime();
            int64 timePassed = this.role.getSessionInactivityTimeout();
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
                stringBuffer.appendlong(timePassed);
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
    

        public bool isRoleValid()
        {
        {
            this.makeSessionValid(BasicUserRoleFactory.getInstance().INSTALLER, this.userName);
            return true.booleanValue();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "isRoleValid()", e);
            }
            return false;
        }
        }
    

        public String validRole()
        {
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("Trying New login<p>");
            return JR.toString(stringBuffer);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to set valid role";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "validRole()", e);
            }
            return error;
        }
        }
    

        public String invalidRole()
        {
        {
            this.weblisketSession.setAuthenticated(false);
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("Sorry your username and password is invalid on this page.");
            stringBuffer.append_("Trying New login<p>");
            return JR.toString(stringBuffer);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to set role invalid";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "invalidRole()", e);
            }
            return error;
        }
        }
    

        public bool isAuthenticationSessionValid()
        {
        {
            if (BooleanUtil.getInstance().getFromString(this.authenticated))
            {
                int32 size = this.roles.size();
                for (int32 index = 0; index < size; index++)
                {
                    BasicUserRole mustBeOfRole = ((BasicUserRole)(Object)(this.roles.get(index)));
                    if ((this.sessionUserName != null) && JR.equals(this.role, mustBeOfRole))
                    {
                        return true.booleanValue();
                    }
                }
                return false.booleanValue();
            }
            return false.booleanValue();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "isAuthenticationSessionValid()", e);
            }
            return false;
        }
        }
    

        public bool processIfNewLogin()
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR))
            {
                this.logUtil.putF(JR.cat(JR.cat(JR.cat("Starting for User: ", JR.str(this.userName)), " Attempt: "), JR.str(this.weblisketSession.getAttempts())), this, "processIfNewLogin()");
            }
            if ((((this.userName != null) && (JString.compareTo(this.userName, StringUtil.getInstance().EMPTY_STRING) != 0)) && (this.password != null)) && (JString.compareTo(this.password, StringUtil.getInstance().EMPTY_STRING) != 0))
            {
                String login = null;
                InstallerInfo installerInfo = new InstallerInfo();
                if (installerInfo.isValid(this.userName, this.password))
                {
                    login = GLOBALS2.LOGINSUCCESS;
                }
                else
                {
                    login = GLOBALS2.LOGINFAILED;
                }
                if (JString.compareTo(login, GLOBALS2.LOGINSUCCESS) == 0)
                {
                    this.weblisketSession.setAttempts(JR.boxInteger(0));
                    return true.booleanValue();
                }
                this.nextAttempt();
                return false.booleanValue();
            }
            this.nextAttempt();
            return false.booleanValue();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "processIfNewLogin()", e);
            }
            return false;
        }
        }
    

        public bool processInvalidation()
        {
        {
            if (BooleanUtil.getInstance().getFromString(this.timeout))
            {
                this.invalidateSession();
                return true.booleanValue();
            }
            {
                this.weblisketSession.setTimeout(BooleanFactory.getInstance().TRUE_STRING);
                return false.booleanValue();
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "isSetToInvalidate()", e);
            }
            return false;
        }
        }
    

        public virtual int32 doStartTag()
        {
        {
            StringUtil stringUtil = StringUtil.getInstance();
            this.request = ((HttpServletRequest)(Object)(this.pageContext.getRequest()));
            this.weblisketSession = new BasicWeblisketSession(this.pageContext);
            this.getFormData();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
            {
                this.logUtil.putF("Started", this, this.tagStrings.DO_START_TAG);
            }
            if (this.command != null)
            {
                if (JString.compareTo(this.command, GLOBALS2.CHANGEPASSWORD) == 0)
                {
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
                    {
                        this.logUtil.putF("Change Password", this, this.tagStrings.DO_START_TAG);
                    }
                    if (!(this.changePassword()))
                    {
                        this.pageContext.getOut().print("Password Change Attempt Failed.<p>");
                        return FileAuthenticationTag.EVAL_BODY_INCLUDE;
                    }
                    else
                    {
                        this.pageContext.getOut().print("Password Changed Successfully.<p>");
                        return FileAuthenticationTag.SKIP_BODY;
                    }
                }
                else if (JString.compareTo(this.command, WeblisketSessionData.INVALIDATESESSION) == 0)
                {
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
                    {
                        this.logUtil.putF("INVALIDATESESSION", this, this.tagStrings.DO_START_TAG);
                    }
                    return this.invalidateSession();
                }
                else
                {
                    if (this.isSessionOld())
                    {
                        if (this.processInvalidation())
                        {
                            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
                            {
                                this.logUtil.putF("Processing Invalidation", this, this.tagStrings.DO_START_TAG);
                            }
                            this.pageContext.getOut().print("Please login again.<p>");
                            if (JString.compareTo(this.command, GLOBALS2.PROCESSBODYIFAUTHENTICATED) == 0)
                            {
                                return TagSupport.SKIP_BODY;
                            }
                            else
                            {
                                return TagSupport.EVAL_BODY_INCLUDE;
                            }
                        }
                        else
                        {
                            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
                            {
                                this.logUtil.putF("Preparing session for invalidation", this, this.tagStrings.DO_START_TAG);
                            }
                            if (JString.compareTo(this.command, GLOBALS2.PROCESSBODYIFAUTHENTICATED) == 0)
                            {
                                return TagSupport.SKIP_BODY;
                            }
                            else
                            {
                                return TagSupport.EVAL_BODY_INCLUDE;
                            }
                        }
                    }
                    if (((((this.userName == null) || (JString.compareTo(this.userName, stringUtil.EMPTY_STRING) == 0)) && ((this.password == null) || (JString.compareTo(this.password, stringUtil.EMPTY_STRING) == 0))) && (this.roles != null)) && this.isAuthenticationSessionValid())
                    {
                        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
                        {
                            this.logUtil.putF("Authenticated session is valid", this, this.tagStrings.DO_START_TAG);
                        }
                        if (JString.compareTo(this.command, GLOBALS2.PROCESSBODYIFAUTHENTICATED) == 0)
                        {
                            return TagSupport.EVAL_BODY_INCLUDE;
                        }
                        else
                        {
                            return TagSupport.SKIP_BODY;
                        }
                    }
                    if (((this.userName != null) && (this.password != null)) && this.processIfNewLogin())
                    {
                        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
                        {
                            this.logUtil.putF("Processing new login.", this, this.tagStrings.DO_START_TAG);
                        }
                        if (this.isRoleValid())
                        {
                            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
                            {
                                this.logUtil.putF("Role is valid - Processing new login", this, this.tagStrings.DO_START_TAG);
                            }
                            this.pageContext.getOut().print(this.validRole());
                            if (JString.compareTo(this.command, GLOBALS2.PROCESSBODYIFAUTHENTICATED) == 0)
                            {
                                return FileAuthenticationTag.EVAL_BODY_INCLUDE;
                            }
                            else
                            {
                                return FileAuthenticationTag.SKIP_BODY;
                            }
                        }
                        else
                        {
                            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
                            {
                                this.logUtil.putF("Role is not valid - Processing new login", this, this.tagStrings.DO_START_TAG);
                            }
                            this.pageContext.getOut().print(this.invalidRole());
                            if (JString.compareTo(this.command, GLOBALS2.PROCESSBODYIFAUTHENTICATED) == 0)
                            {
                                return FileAuthenticationTag.SKIP_BODY;
                            }
                            else
                            {
                                return FileAuthenticationTag.EVAL_BODY_INCLUDE;
                            }
                        }
                    }
                    else
                    {
                        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
                        {
                            this.logUtil.putF("Invalid Login", this, this.tagStrings.DO_START_TAG);
                        }
                        if ((((this.userName != null) && (JString.compareTo(this.userName, StringUtil.getInstance().EMPTY_STRING) != 0)) && (this.password != null)) && (JString.compareTo(this.password, StringUtil.getInstance().EMPTY_STRING) != 0))
                        {
                            this.pageContext.getOut().print("Sorry your username and/or password is invalid.<p>");
                        }
                    }
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
                    {
                        StringMaker stringBuffer = new StringMaker();
                        stringBuffer.append_("Major authentication error - userName: ");
                        stringBuffer.append_(this.userName);
                        stringBuffer.append_(" Password: ");
                        stringBuffer.append_(this.password);
                        stringBuffer.append_(" Command: ");
                        stringBuffer.append_(this.command);
                        this.logUtil.putF(JR.toString(stringBuffer), this, this.tagStrings.DO_START_TAG);
                    }
                    if (JString.compareTo(this.command, GLOBALS2.PROCESSBODYIFAUTHENTICATED) == 0)
                    {
                        return TagSupport.SKIP_BODY;
                    }
                    else
                    {
                        return TagSupport.EVAL_BODY_INCLUDE;
                    }
                }
            }
            return FileAuthenticationTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return FileAuthenticationTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return FileAuthenticationTag.SKIP_BODY;
        }
        }
    }
}

