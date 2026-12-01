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

    public interface UserEntityInterface : BasicDataTableInterface
    {
        BasicArrayList getAdministrators();
        BasicArrayList getStoreManagers(StoreFrontInterface storeFrontInterface);
        BasicArrayList getCustomers();
        BasicArrayList getUsersWithRole(UserRole userRole);
        BasicArrayList getUsers(StoreFrontInterface storeFrontInterface);
        UserInterface getUser(String userName);
        String login(String userName, String password);
        void deleteWhere(String key, String value);
        void insert(BasicArrayList values);
        void update(String userName, HashMap updatedValues);
    }
}

