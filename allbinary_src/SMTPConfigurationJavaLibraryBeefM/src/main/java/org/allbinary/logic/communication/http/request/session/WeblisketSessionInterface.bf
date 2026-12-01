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

    public interface WeblisketSessionInterface
    {
        void clear();
        Object getAttempts();
        String getAuthentication();
        int64 getCreationTime();
        String getId();
        int64 getLastAccessedTime();
        OrderInterface getOrder();
        String getPassword();
        String getPaymentMethod();
        UserRole getRole();
        String getStoreName();
        String getTimeout();
        String getUserName();
        String getWebAppPath();
        void removeBasket();
        void setAttempts(Object value);
        void setAuthenticated();
        void setAuthenticated(bool value);
        void setPassword(String password);
        void setPaymentMethod(String value);
        void setRole(UserRole aRole);
        void setStoreName(String value);
        void setTimeout(String value);
        void setUserName(String userName);
    }
}

