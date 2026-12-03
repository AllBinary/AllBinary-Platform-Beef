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

    public class BasicWeblisketSession
    {
        public HttpSession session;
        public PageContext pageContext;
    

        public this(PageContext pageContext)
        {
        this.pageContext = pageContext;
        HttpServletRequest request = ((HttpServletRequest)(Object)(pageContext.getRequest()));
        this.session = request.getSession(true);
        }
    

        public virtual void setRole(BasicUserRole aRole)
        {
        this.session.setAttribute(JR.toString(BasicUserRoleData.NAME), aRole);
        }
    

        public virtual BasicUserRole getRole()
        {
        return ((BasicUserRole)(Object)(this.session.getAttribute(JR.toString(BasicUserRoleData.NAME))));
        }
    

        public virtual void setPassword(String password)
        {
        this.session.setAttribute(UserData.PASSWORD, password);
        }
    

        public virtual void setUserName(String userName)
        {
        this.session.setAttribute(UserData.USERNAME, userName);
        }
    

        public virtual void setPaymentMethod(String value)
        {
        this.session.setAttribute(JR.toString(PaymentGatewayData.NAME), value);
        }
    

        public virtual void setAuthenticated()
        {
        this.session.setAttribute(WeblisketSessionData.AUTHENTICATED, BooleanFactory.getInstance().TRUE_STRING);
        }
    

        public virtual void setAttempts(Object value)
        {
        this.session.setAttribute(WeblisketSessionData.ATTEMPTS, value);
        }
    

        public virtual void setTimeout(String value)
        {
        this.session.setAttribute(WeblisketSessionData.TIMEOUT, value);
        }
    

        public virtual void setStoreName(String value)
        {
        this.session.setAttribute(StoreFrontData.getInstance().NAME, value);
        }
    

        public virtual String getWebAppPath()
        {
        return ((String)(Object)(this.session.getAttribute(GLOBALS2.WEBAPPPATH)));
        }
    

        public virtual String getUserName()
        {
        return ((String)(Object)(this.session.getAttribute(UserData.USERNAME)));
        }
    

        public virtual String getPassword()
        {
        return ((String)(Object)(this.session.getAttribute(UserData.PASSWORD)));
        }
    

        public virtual String getPaymentMethod()
        {
        return ((String)(Object)(this.session.getAttribute(JR.toString(PaymentGatewayData.NAME))));
        }
    

        public virtual String getAuthentication()
        {
        return ((String)(Object)(this.session.getAttribute(WeblisketSessionData.AUTHENTICATED)));
        }
    

        public virtual Object getAttempts()
        {
        return ((Object)(this.session.getAttribute(WeblisketSessionData.ATTEMPTS)));
        }
    

        public virtual String getTimeout()
        {
        return ((String)(Object)(this.session.getAttribute(WeblisketSessionData.TIMEOUT)));
        }
    

        public virtual String getStoreName()
        {
        return ((String)(Object)(this.session.getAttribute(StoreFrontData.getInstance().NAME)));
        }
    

        public virtual void setAuthenticated(bool value)
        {
        this.session.setAttribute(WeblisketSessionData.AUTHENTICATED, BooleanFactory.getInstance().FALSE_STRING);
        }
    

        public virtual void clear()
        {
        this.session.removeAttribute(WeblisketSessionData.AUTHENTICATED);
        this.session.removeAttribute(WeblisketSessionData.TIMEOUT);
        this.session.removeAttribute(JR.toString(BasicUserRoleData.NAME));
        this.session.removeAttribute(UserData.USERNAME);
        }
    

        public virtual int64 getCreationTime()
        {
        return this.session.getCreationTime();
        }
    

        public virtual int64 getLastAccessedTime()
        {
        int64 lastAccessedTime = this.session.getLastAccessedTime();
        return lastAccessedTime;
        }
    }
}

