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

    public class CreateUserFactory
    {
    

        public this()
        {
        }
    

        public static UserInterface getInstance(HashMap hashMap)
        {
        if (hashMap != null)
        {
            String roleString = ((String)(Object)(hashMap.get(JString.toString(UserRoleData.NAME))));
            if (!(StringValidationUtil.getInstance().isEmpty(roleString)))
            {
                UserRole role = UserRoleB.getRole(roleString);
                return role.getUserFactory().getInstance(hashMap);
            }
            else
            {
                { JR.Throw(new JException("No Role Specified")); return default; }
            }
        }
        else
        {
            { JR.Throw(new JException("Null HashMap")); return default; }
        }
        }
    }
}

