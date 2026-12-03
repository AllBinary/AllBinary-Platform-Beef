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

    public class StoreFrontUsersStatistics : StoreFrontUsersStatisticsInterface
    {
        public Object totalNumberOfUsers;
        public HashMap totalUsersByRoleHashMap;
    

        public this(StoreFrontInterface storeFrontInterface)
        {
        this.totalUsersByRoleHashMap = StdUtil.getInstance().createHashMap();
        UserEntityInterface userEntityInterface = UserEntityFactory.getInstance();
        BasicArrayList userVector = userEntityInterface.getCustomers();
        this.totalNumberOfUsers = JR.boxLong(userVector.size());
        int32 size = userVector.size();
        for (int32 index = 0; index < size; index++)
        {
            UserInterface userInterface = ((UserInterface)(Object)(userVector.get(index)));
            UserRole nextUserRole = userInterface.getRole();
            Object currentNumberOfUsersForRole = this.getNewTotal(nextUserRole);
            this.totalUsersByRoleHashMap.put(nextUserRole, currentNumberOfUsersForRole);
        }
        }
    

        public Object getNewTotal(UserRole userRole)
        {
        Object numberOfUsersForRoleLong = ((Object)(this.totalUsersByRoleHashMap.get(userRole)));
        if (numberOfUsersForRoleLong == null)
        {
            numberOfUsersForRoleLong = JR.boxLong(0);
        }
        return JR.boxLong(JR.longValue(numberOfUsersForRoleLong) + 1);
        }
    

        public virtual Object getNumberOfUsers()
        {
        return this.totalNumberOfUsers;
        }
    

        public virtual Object getNumberOfUsersByRole(String role)
        {
        Object totalForRole = ((Object)(this.totalUsersByRoleHashMap.get(role)));
        return totalForRole;
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.put(StoreFrontUsersStatisticsData.getInstance().NUMBEROFUSERS, JR.toString(this.getNumberOfUsers()));
        Set setOfUserRoles = this.totalUsersByRoleHashMap.keySet();
        UserRole nextUserRole = null;
        Object[] userRoleArray = setOfUserRoles.toArray();
        int32 size = ((int32)userRoleArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            nextUserRole = ((UserRole)(Object)(userRoleArray[index]));
            Object totalForRole = ((Object)(this.totalUsersByRoleHashMap.get(nextUserRole)));
            hashMap.put(JR.toString(nextUserRole), JR.toString(totalForRole));
        }
        return hashMap;
        }
    

        public virtual BasicArrayList toVector()
        {
        return null;
        }
    

        public virtual Object getKey()
        {
        return null;
        }
    }
}

