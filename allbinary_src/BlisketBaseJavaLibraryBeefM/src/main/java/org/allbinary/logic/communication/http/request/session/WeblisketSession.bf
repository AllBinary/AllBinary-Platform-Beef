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

    public class WeblisketSession : WeblisketSessionInterface
    {
        public HttpSession session;
    

        public this(HashMap hashMap, PageContext pageContext) : this(hashMap, ((HttpServletRequest)(Object)(pageContext.getRequest())))
        {
        
        }
    

        public this(HashMap hashMap, HttpServletRequest httpServletRequest)
        {
        HashMap propertiesHashMap = hashMap;
        HttpServletRequest request = httpServletRequest;
        this.session = request.getSession(true);
        if (this.getStoreName() == null)
        {
            this.setStoreName(((String)(Object)(propertiesHashMap.get(StoreFrontData.getInstance().NAME))));
        }
        }
    

        public virtual String getId()
        {
        return this.session.getId();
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
    

        public virtual void setRole(UserRole aRole)
        {
        this.session.setAttribute(JR.toString(UserRoleData.NAME), aRole);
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
    

        public virtual UserRole getRole()
        {
        UserRole userRole = ((UserRole)(Object)(this.session.getAttribute(JR.toString(UserRoleData.NAME))));
        if (userRole != null)
        {
            return UserRoleB.getRole(userRole.getBasicUserRole().getRole());
        }
        else
        {
            return null;
        }
        }
    

        public virtual OrderInterface getOrder()
        {
        StoreFrontInterface storeFrontInterface = StoreFrontFactory.getInstance(this.getStoreName());
        String basketName = storeFrontInterface.getBasketName();
        if (!(StringValidationUtil.getInstance().isEmpty(basketName)))
        {
            OrderInterface orderInterface = ((OrderInterface)(Object)(this.session.getAttribute(basketName)));
            if (orderInterface == null)
            {
                orderInterface = ((OrderInterface)(Object)(new Order(new Basket())));
            }
            this.session.setAttribute(basketName, orderInterface);
            return orderInterface;
        }
        else
        {
            { JR.Throw(new JException("Basket Name Not Found")); return default; }
        }
        }
    

        public virtual void setAuthenticated(bool value)
        {
        this.session.setAttribute(WeblisketSessionData.AUTHENTICATED, BooleanFactory.getInstance().FALSE_STRING);
        }
    

        public virtual void clear()
        {
        this.session.removeAttribute(WeblisketSessionData.AUTHENTICATED);
        this.session.removeAttribute(WeblisketSessionData.TIMEOUT);
        this.session.removeAttribute(JR.toString(UserRoleData.NAME));
        this.session.removeAttribute(UserData.USERNAME);
        }
    

        public virtual int64 getCreationTime()
        {
        return this.session.getCreationTime();
        }
    

        public virtual int64 getLastAccessedTime()
        {
        return this.session.getLastAccessedTime();
        }
    

        public virtual void removeBasket()
        {
        StoreFrontInterface storeFrontInterface = StoreFrontFactory.getInstance(this.getStoreName());
        String basketName = storeFrontInterface.getBasketName();
        if (!(StringValidationUtil.getInstance().isEmpty(basketName)))
        {
            this.session.removeAttribute(basketName);
        }
        }
    }
}

