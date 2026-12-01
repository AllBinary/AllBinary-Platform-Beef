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

    public class UserRole : Serializable
    {
        public BasicUserRole basicUserRole;
        public UserFactoryInterface userFactoryInterface;
    

        public this(BasicUserRole aBasicUserRole, UserFactoryInterface aUserFactoryInterface)
        {
        this.basicUserRole = aBasicUserRole;
        this.userFactoryInterface = aUserFactoryInterface;
        }
    

        public override String toString()
        {
        return JR.toString(this.basicUserRole);
        }
    

        public virtual BasicUserRole getBasicUserRole()
        {
        return this.basicUserRole;
        }
    

        public virtual UserFactoryInterface getUserFactory()
        {
        return this.userFactoryInterface;
        }
    

        public virtual int64 getSessionTimeout()
        {
        return this.basicUserRole.getSessionTimeout();
        }
    

        public virtual int64 getSessionInactivityTimeout()
        {
        return this.basicUserRole.getSessionInactivityTimeout();
        }
    }
}

