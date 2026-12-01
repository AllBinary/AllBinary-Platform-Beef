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

    public class BasicUserRoleFactory
    {
        public int64 INACTIVITYTIMEOUT;
        public int64 CUSTOMERTIMEOUT;
        public int64 CUSTOMERMAXSESSIONTIME;
        public int64 MAXSESSIONTIME;
        public BasicUserRole INSTALLER;
        public BasicUserRole ADMINISTRATOR;
        public BasicUserRole CUSTOMER;
        public BasicUserRole SUBSCRIBERCUSTOMER;
        public BasicUserRole WHOLESALECUSTOMER;
        public BasicUserRole STOREMANAGER;
        public BasicUserRole PRODUCTMANAGER;
        public BasicUserRole CUSTOMERMANAGER;
        public BasicUserRole PAYMENTMANAGER;
        public BasicUserRole ORDERMANAGER;
        public BasicUserRole WEBMANAGER;
        public BasicUserRole REVIEWER;
        public BasicUserRole SHIPPING;
        public BasicUserRole ADJUSTER;
        public BasicUserRole WORKFLOWEDITOR;
        public BasicUserRole WIZARD;
        public BasicUserRole VIEWEDITOR;
        public static BasicUserRoleFactory instance;

        static this()
        {
            BasicUserRoleFactory.instance = new BasicUserRoleFactory();
        }

        public this()
        {
            this.jfields_BasicUserRoleFactory();
        }

        public void jfields_BasicUserRoleFactory()
        {
            this.INACTIVITYTIMEOUT = 360000000;
            this.CUSTOMERTIMEOUT = 360000000;
            this.CUSTOMERMAXSESSIONTIME = 360000000;
            this.MAXSESSIONTIME = 360000000;
            this.INSTALLER = new BasicUserRole("Installer", 16, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
            this.ADMINISTRATOR = new BasicUserRole("Administrator", 0, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
            this.CUSTOMER = new BasicUserRole("CustomerUser", "Customer User", 1, this.CUSTOMERTIMEOUT, this.CUSTOMERMAXSESSIONTIME);
            this.SUBSCRIBERCUSTOMER = new BasicUserRole("SubscriberUser", "Subscriber User", 2, this.CUSTOMERTIMEOUT, this.CUSTOMERMAXSESSIONTIME);
            this.WHOLESALECUSTOMER = new BasicUserRole("WholesaleUser", "Wholesale User", 3, this.CUSTOMERTIMEOUT, this.CUSTOMERMAXSESSIONTIME);
            this.STOREMANAGER = new BasicUserRole("StoreManager", "Store Manager", 4, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
            this.PRODUCTMANAGER = new BasicUserRole("ProductManager", "Product Manager", 5, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
            this.CUSTOMERMANAGER = new BasicUserRole("UserManager", "User Manager", 6, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
            this.PAYMENTMANAGER = new BasicUserRole("PaymentManager", "Payment Manager", 7, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
            this.ORDERMANAGER = new BasicUserRole("OrderManager", "Order Manager", 8, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
            this.WEBMANAGER = new BasicUserRole("WebManager", "Web Manager", 9, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
            this.REVIEWER = new BasicUserRole("Reviewer", 10, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
            this.SHIPPING = new BasicUserRole("Shipping", 11, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
            this.ADJUSTER = new BasicUserRole("Adjuster", 12, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
            this.WORKFLOWEDITOR = new BasicUserRole("WorkFlowEditor", "WorkFlow Editor", 13, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
            this.WIZARD = new BasicUserRole("WizardUser", "Wizard User", 14, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
            this.VIEWEDITOR = new BasicUserRole("ViewEditor", "View Editor", 15, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
        }
    

        public static BasicUserRoleFactory getInstance()
        {
        return BasicUserRoleFactory.instance;
        }
    }
}

