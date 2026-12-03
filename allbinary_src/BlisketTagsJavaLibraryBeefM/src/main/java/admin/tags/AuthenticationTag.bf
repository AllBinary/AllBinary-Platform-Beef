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

    public class AuthenticationTag : CustomTagSupport
    {
        public LogUtil logUtil;
        public String command;
        public String userName;
        public String password;
        public String newPassword;
        public BasicArrayList roles;
        public HashMap propertiesHashMap;

        public void jfields_AuthenticationTag()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_AuthenticationTag();
        StringUtil stringUtil = StringUtil.getInstance();
        this.userName = stringUtil.EMPTY_STRING;
        this.password = stringUtil.EMPTY_STRING;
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
    

        public bool changePassword()
        {
        {
            Object anyType = new AuthenticationRequestHelperFactory().getInstance(this.propertiesHashMap, this.pageContext);
            String addressHelperClass = JR.getClass(anyType);
            Method method = addressHelperClass.getMethod("changePassword", null);
            Object result = ((Object)(method.invoke(anyType, null)));
            return JR.booleanValue(result);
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
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "changePassword()", e);
            }
            return false;
        }
        }
    

        public bool newPassword()
        {
        {
            Object anyType = new AuthenticationRequestHelperFactory().getInstance(this.propertiesHashMap, this.pageContext);
            String addressHelperClass = JR.getClass(anyType);
            Method method = addressHelperClass.getMethod("newPassword", null);
            Object result = ((Object)(method.invoke(anyType, null)));
            return JR.booleanValue(result);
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
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "newPassword()", e);
            }
            return false;
        }
        }
    

        public int32 invalidateSession()
        {
        {
            Object anyType = new AuthenticationHelperFactory().getInstance(this.propertiesHashMap, this.pageContext);
            String addressHelperClass = JR.getClass(anyType);
            Method method = addressHelperClass.getMethod("invalidateSession", null);
            Object resultInteger = ((Object)(method.invoke(anyType, null)));
            return JR.intValue(resultInteger);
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
            return TagSupport.SKIP_BODY;
        }
        }
    

        public bool isSessionOld()
        {
        {
            Object anyType = new AuthenticationHelperFactory().getInstance(this.propertiesHashMap, this.pageContext);
            String helperClass = JR.getClass(anyType);
            Method method = helperClass.getMethod("isSessionOld", null);
            Object resultBoolean = ((Object)(method.invoke(anyType, null)));
            return JR.booleanValue(resultBoolean);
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
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "isSessionOld()", e);
            }
            return false;
        }
        }
    

        public bool isRoleValid()
        {
        {
            Object anyType = new AuthenticationRequestHelperFactory().getInstance(this.propertiesHashMap, this.pageContext);
            String addressHelperClass = JR.getClass(anyType);
            String[] methodParams = new String[] (JR.getClass(this.userName), JR.getClass(this.password), JR.getClass(this.roles));
            Method method = addressHelperClass.getMethod("isRoleValid", methodParams);
            Object[] methodArgs = new Object[] (this.userName, this.password, this.roles);
            Object resultBoolean = ((Object)(method.invoke(anyType, methodArgs)));
            return JR.booleanValue(resultBoolean);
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
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "isRoleValid()", e);
            }
            return false;
        }
        }
    

        public String validRole()
        {
        {
            Object anyType = new AuthenticationHelperFactory().getInstance(this.propertiesHashMap, this.pageContext);
            String addressHelperClass = JR.getClass(anyType);
            Method method = addressHelperClass.getMethod("validRole", null);
            String result = ((String)(Object)(method.invoke(anyType, null)));
            return result;
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            { JR.Throw(e); return default; }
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
            Object anyType = new AuthenticationHelperFactory().getInstance(this.propertiesHashMap, this.pageContext);
            String addressHelperClass = JR.getClass(anyType);
            Method method = addressHelperClass.getMethod("invalidRole", null);
            String result = ((String)(Object)(method.invoke(anyType, null)));
            return result;
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            { JR.Throw(e); return default; }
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
            Object anyType = new AuthenticationHelperFactory().getInstance(this.propertiesHashMap, this.pageContext);
            String addressHelperClass = JR.getClass(anyType);
            String[] methodParams = new String[] (JR.getClass(this.roles));
            Method method = addressHelperClass.getMethod("isAuthenticationSessionValid", methodParams);
            Object[] methodArgs = new Object[] (this.roles);
            Object resultBoolean = ((Object)(method.invoke(anyType, methodArgs)));
            return JR.booleanValue(resultBoolean);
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
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "isAuthenticationSessionValid()", e);
            }
            return false;
        }
        }
    

        public bool processIfNewLogin()
        {
        {
            Object anyType = new AuthenticationHelperFactory().getInstance(this.propertiesHashMap, this.pageContext);
            String helperClass = JR.getClass(anyType);
            String[] methodParams = new String[] (JR.getClass(this.userName), JR.getClass(this.password));
            Method method = helperClass.getMethod("processIfNewLogin", methodParams);
            Object[] methodArgs = new Object[] (this.userName, this.password);
            Object resultBoolean = ((Object)(method.invoke(anyType, methodArgs)));
            return JR.booleanValue(resultBoolean);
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
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "processIfNewLogin()", e);
            }
            return false;
        }
        }
    

        public bool processInvalidation()
        {
        {
            Object anyType = new AuthenticationHelperFactory().getInstance(this.propertiesHashMap, this.pageContext);
            String addressHelperClass = JR.getClass(anyType);
            Method method = addressHelperClass.getMethod("processInvalidation", null);
            Object resultBoolean = ((Object)(method.invoke(anyType, null)));
            return JR.booleanValue(resultBoolean);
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
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "isSetToInvalidate()", e);
            }
            return false;
        }
        }
    

        public virtual int32 doStartTag()
        {
        {
            StringUtil stringUtil = StringUtil.getInstance();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
            {
                HttpServletRequest request = ((HttpServletRequest)(Object)(this.pageContext.getRequest()));
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_(" Request URI: ");
                stringBuffer.append_(request.getRequestURI());
                this.logUtil.putF(JR.toString(stringBuffer), this, this.tagStrings.DO_START_TAG);
            }
            if (this.command != null)
            {
                this.propertiesHashMap = StdUtil.getInstance().createHashMap();
                if (JString.compareTo(this.command, GLOBALS2.NEWPASSWORD) == 0)
                {
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
                    {
                        this.logUtil.putF("New Password", this, this.tagStrings.DO_START_TAG);
                    }
                    if (!(this.newPassword()))
                    {
                        this.pageContext.getOut().print("New Password Request Failed.<p/>");
                        return AuthenticationTag.EVAL_BODY_INCLUDE;
                    }
                    else
                    {
                        this.pageContext.getOut().print("New Password Was Sent.<p/>");
                        return AuthenticationTag.SKIP_BODY;
                    }
                }
                else if (JString.compareTo(this.command, GLOBALS2.CHANGEPASSWORD) == 0)
                {
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
                    {
                        this.logUtil.putF("Change Password", this, this.tagStrings.DO_START_TAG);
                    }
                    if (!(this.changePassword()))
                    {
                        this.pageContext.getOut().print("Password Change Attempt Failed.<p/>");
                        return AuthenticationTag.EVAL_BODY_INCLUDE;
                    }
                    else
                    {
                        this.pageContext.getOut().print("Password Changed Successfully.<p/>");
                        return AuthenticationTag.SKIP_BODY;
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
                                return AuthenticationTag.EVAL_BODY_INCLUDE;
                            }
                            else
                            {
                                return AuthenticationTag.SKIP_BODY;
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
                                return AuthenticationTag.SKIP_BODY;
                            }
                            else
                            {
                                return AuthenticationTag.EVAL_BODY_INCLUDE;
                            }
                        }
                    }
                    else
                    {
                        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
                        {
                            this.logUtil.putF("Invalid Login", this, this.tagStrings.DO_START_TAG);
                        }
                        if ((((this.userName != null) && (JString.compareTo(this.userName, stringUtil.EMPTY_STRING) != 0)) && (this.password != null)) && (JString.compareTo(this.password, stringUtil.EMPTY_STRING) != 0))
                        {
                            this.pageContext.getOut().print("Sorry your username and/or password is invalid.<p/>");
                        }
                    }
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
                    {
                        this.logUtil.putF(JR.toString(new StringMaker().append_("Major authentication error - userName: ").append_(this.userName).append_(" Password: ").append_(this.password).append_(" Command: ").append_(this.command)), this, this.tagStrings.DO_START_TAG);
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
            return AuthenticationTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return AuthenticationTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return AuthenticationTag.SKIP_BODY;
        }
        }
    }
}

