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

    public class StoreRoleFactory
    {
        public BasicArrayList roles;
        public BasicArrayList subscriberRoles;
        public BasicArrayList wholesaleRoles;
        public static StoreRoleFactory instance;

        static this()
        {
            StoreRoleFactory.instance = new StoreRoleFactory();
        }

        public void jfields_StoreRoleFactory()
        {
            this.roles = new BasicArrayListD();
            this.subscriberRoles = new BasicArrayListD();
            this.wholesaleRoles = new BasicArrayListD();
        }
    

        public static StoreRoleFactory getInstance()
        {
        return StoreRoleFactory.instance;
        }
    

        public this()
        {
            this.jfields_StoreRoleFactory();
        BasicUserRoleFactory basicUserRoleFactory = BasicUserRoleFactory.getInstance();
        this.roles.add(basicUserRoleFactory.CUSTOMER);
        this.roles.add(basicUserRoleFactory.SUBSCRIBERCUSTOMER);
        this.roles.add(basicUserRoleFactory.WHOLESALECUSTOMER);
        this.subscriberRoles.add(basicUserRoleFactory.SUBSCRIBERCUSTOMER);
        this.wholesaleRoles.add(basicUserRoleFactory.WHOLESALECUSTOMER);
        }
    

        public virtual BasicArrayList getRoles()
        {
        return this.roles;
        }
    

        public virtual BasicArrayList getSubscriberRoles()
        {
        return this.subscriberRoles;
        }
    

        public virtual BasicArrayList getWholesaleRoles()
        {
        return this.wholesaleRoles;
        }
    }
}

