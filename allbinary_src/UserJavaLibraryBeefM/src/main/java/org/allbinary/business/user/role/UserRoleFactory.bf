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

    public class UserRoleFactory
    {
        public BasicUserRoleFactory basicUserRoleFactory;
        public UserRole INSTALLER;
        public UserRole ADMINISTRATOR;
        public UserRole CUSTOMER;
        public UserRole SUBSCRIBERCUSTOMER;
        public UserRole WHOLESALECUSTOMER;
        public UserRole STOREMANAGER;
        public UserRole PRODUCTMANAGER;
        public UserRole CUSTOMERMANAGER;
        public UserRole PAYMENTMANAGER;
        public UserRole ORDERMANAGER;
        public UserRole WEBMANAGER;
        public UserRole REVIEWER;
        public UserRole SHIPPING;
        public UserRole ADJUSTER;
        public UserRole WORKFLOWEDITOR;
        public UserRole WIZARD;
        public UserRole VIEWEDITOR;
        public static UserRoleFactory instance;

        static this()
        {
            UserRoleFactory.instance = new UserRoleFactory();
        }

        public this()
        {
            this.jfields_UserRoleFactory();
        }

        public void jfields_UserRoleFactory()
        {
            this.basicUserRoleFactory = BasicUserRoleFactory.getInstance();
            this.INSTALLER = new UserRoleB(this.basicUserRoleFactory.INSTALLER, null);
            this.ADMINISTRATOR = new UserRoleB(this.basicUserRoleFactory.ADMINISTRATOR, new AdminUserFactory());
            this.CUSTOMER = new UserRoleB(this.basicUserRoleFactory.CUSTOMER, new UserFactory());
            this.SUBSCRIBERCUSTOMER = new UserRoleB(this.basicUserRoleFactory.SUBSCRIBERCUSTOMER, new SubscriberUserFactory());
            this.WHOLESALECUSTOMER = new UserRoleB(this.basicUserRoleFactory.WHOLESALECUSTOMER, new WholesaleUserFactory());
            this.STOREMANAGER = new UserRoleB(this.basicUserRoleFactory.STOREMANAGER, new StoreAdminUserFactory());
            this.PRODUCTMANAGER = new UserRoleB(this.basicUserRoleFactory.PRODUCTMANAGER, new ProductStoreAdminUserFactory());
            this.CUSTOMERMANAGER = new UserRoleB(this.basicUserRoleFactory.CUSTOMERMANAGER, new CustomerStoreAdminUserFactory());
            this.PAYMENTMANAGER = new UserRoleB(this.basicUserRoleFactory.PAYMENTMANAGER, new PaymentStoreAdminUserFactory());
            this.ORDERMANAGER = new UserRoleB(this.basicUserRoleFactory.ORDERMANAGER, new OrderStoreAdminUserFactory());
            this.WEBMANAGER = new UserRoleB(this.basicUserRoleFactory.WEBMANAGER, new WebStoreAdminUserFactory());
            this.REVIEWER = new UserRoleB(this.basicUserRoleFactory.REVIEWER, new ReviewOrderStoreAdminUserFactory());
            this.SHIPPING = new UserRoleB(this.basicUserRoleFactory.SHIPPING, new ShipOrderStoreAdminUserFactory());
            this.ADJUSTER = new UserRoleB(this.basicUserRoleFactory.ADJUSTER, new AdjustOrderStoreAdminUserFactory());
            this.WORKFLOWEDITOR = new UserRoleB(this.basicUserRoleFactory.WORKFLOWEDITOR, new WorkflowEditorWebStoreAdminUserFactory());
            this.WIZARD = new UserRoleB(this.basicUserRoleFactory.WIZARD, new WizardWebStoreAdminUserFactory());
            this.VIEWEDITOR = new UserRoleB(this.basicUserRoleFactory.VIEWEDITOR, new ViewEditorWebStoreAdminUserFactory());
        }
    

        public static UserRoleFactory getInstance()
        {
        return UserRoleFactory.instance;
        }
    }
}

