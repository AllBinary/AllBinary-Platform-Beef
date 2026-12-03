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

    public class UserRoleB : UserRole
    {
        public static BasicArrayList roleVector;

        static this()
        {
            UserRoleB.roleVector = new BasicArrayListD();
        }
    

        public this(BasicUserRole aBasicUserRole, UserFactoryInterface aUserFactoryInterface) : base(aBasicUserRole, aUserFactoryInterface)
        {
        
        UserRoleB.roleVector.add(this);
        }
    

        public static UserRole getRole(String role)
        {
        UserRoleFactory.getInstance();
        if (!(StringValidationUtil.getInstance().isEmpty(role)))
        {
            BasicArrayList roleVector = UserRoleB.getAll();
            int32 size = roleVector.size();
            for (int32 index = 0; index < size; index++)
            {
                UserRole userRole = ((UserRole)(Object)(roleVector.get(index)));
                if (JString.compareTo(role, JR.toString(userRole)) == 0)
                {
                    return userRole;
                }
            }
        }
        { JR.Throw(new JException(JR.cat("Unable to get role - Unknown Role = ", JR.str(role)))); return default; }
        }
    

        public static BasicArrayList getAll()
        {
        UserRoleFactory.getInstance();
        return UserRoleB.roleVector;
        }
    }
}

