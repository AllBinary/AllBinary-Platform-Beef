// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2026 AllBinary 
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

    public class BasicUserRoles
    {
        public BasicArrayList roleVector;
        public static BasicUserRoles instance;

        static this()
        {
            BasicUserRoles.instance = new BasicUserRoles();
        }

        public this()
        {
            this.jfields_BasicUserRoles();
        }

        public void jfields_BasicUserRoles()
        {
            this.roleVector = new BasicArrayListD();
        }
    

        public static BasicUserRoles getInstance()
        {
        return BasicUserRoles.instance;
        }
    

        public virtual BasicUserRole getRole(String role)
        {
        BasicArrayList roleVector = this.getAll();
        int32 size = roleVector.size();
        for (int32 index = 0; index < size; index++)
        {
            BasicUserRole userRole = ((BasicUserRole)(Object)(roleVector.get(index)));
            if (JString.compareTo(role, JR.toString(userRole)) == 0)
            {
                return userRole;
            }
        }
        { JR.Throw(new JException("Unable to get role - Unknown Role")); return default; }
        }
    

        public virtual BasicArrayList getAll()
        {
        return this.roleVector;
        }
    }
}

