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

    public class BasicUserRole : Serializable
    {
        public int32 m_int_RoleId;
        public String role;
        public String displayValue;
        public int64 sessionTimeout;
        public int64 sessionInactivityTimeout;
    

        public this(String aRole, int32 a_int_RoleId, int64 aSessionTimeout, int64 aSessionInactivityTimeout) : this(aRole, aRole, a_int_RoleId, aSessionTimeout, aSessionInactivityTimeout)
        {
        
        }
    

        public this(String aRole, String aDisplayValue, int32 a_int_RoleId, int64 aSessionTimeout, int64 aSessionInactivityTimeout)
        {
        this.m_int_RoleId = a_int_RoleId;
        this.role = aRole;
        this.displayValue = aDisplayValue;
        this.sessionTimeout = aSessionTimeout;
        this.sessionInactivityTimeout = aSessionInactivityTimeout;
        BasicUserRoles.getInstance().roleVector.add(this);
        }
    

        public int32 getRoleId()
        {
        return this.m_int_RoleId;
        }
    

        public virtual String getRole()
        {
        return this.role;
        }
    

        public virtual int64 getSessionTimeout()
        {
        return this.sessionTimeout;
        }
    

        public virtual int64 getSessionInactivityTimeout()
        {
        return this.sessionInactivityTimeout;
        }
    

        public virtual bool equals(BasicUserRole basicUserRole)
        {
        if (this.getRoleId() == basicUserRole.getRoleId())
        {
            return true;
        }
        return false;
        }
    

        public override String toString()
        {
        return this.getRole();
        }
    }
}

