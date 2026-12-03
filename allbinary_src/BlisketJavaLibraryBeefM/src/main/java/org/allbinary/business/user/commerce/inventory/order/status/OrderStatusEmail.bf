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

    public class OrderStatusEmail
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public AbeClientInformationInterface abeClientInformation;
        public OrderHistory orderHistory;
        public StoreFrontInterface storeFrontInterface;
        public UserInterface user;

        public void jfields_OrderStatusEmail()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(AbeClientInformationInterface abeClientInformation, OrderHistory orderHistory)
        {
            this.jfields_OrderStatusEmail();
        this.abeClientInformation = abeClientInformation;
        this.orderHistory = orderHistory;
        String storeName = orderHistory.getStoreName();
        this.storeFrontInterface = StoreFrontFactory.getInstance(storeName);
        this.user = UserEntityFactory.getInstance().getUser(orderHistory.getUserName());
        }
    

        public virtual void process()
        {
        this.notifyStoreAdmin();
        this.notifyUser();
        }
    

        public void notifyStoreAdmin()
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
            {
                this.logUtil.putF("Order Email", this, "emailStoreAdmin");
            }
            String adminEmailSubject = JR.cat(JR.cat("Order ", JR.str(this.orderHistory.getStatus())), " Attempt");
            String adminEmailTextBody = JR.cat(JR.cat(JR.cat("Order attempt: ", JR.str(this.orderHistory.getId())), " Preprocessing by: "), JR.str(this.user.getUserName()));
            BasicEmailInfo adminBasicEmailInfo = ((BasicEmailInfo)(Object)(new AdminEmailInfo(adminEmailSubject, adminEmailTextBody)));
            BasicEmailInfo storeAdminBasicEmailInfo = ((BasicEmailInfo)(Object)(new StoreEmailInfo(this.storeFrontInterface, adminEmailSubject, adminEmailTextBody)));
            EmailInfo storeAdminEmailInfo = new EmailInfo(storeAdminBasicEmailInfo);
            EmailInfo adminEmailInfo = new EmailInfo(adminBasicEmailInfo);
            UserEmailEventNameData userEmailEventNameData = UserEmailEventNameData.getInstance(this.orderHistory.getStatus());
            UserEmailEventHandler adminUserEmailEventHandler = AdminUserEmailEventHandlerSingletons.getInstance().getInstance(this.abeClientInformation, userEmailEventNameData);
            UserEmailEventHandler storeAdminUserEmailEventHandler = StoreAdminUserEmailEventHandlerSingletons.getInstance().getInstance(userEmailEventNameData, this.abeClientInformation, this.storeFrontInterface);
            storeAdminUserEmailEventHandler.receiveEmailInfo(userEmailEventNameData, storeAdminEmailInfo);
            adminUserEmailEventHandler.receiveEmailInfo(userEmailEventNameData, adminEmailInfo);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "emailAdmin", e);
            }
        }
        }
    

        public void notifyUser()
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
            {
                this.logUtil.putF("Email User", this, "notifyUser()");
            }
            String subject = JR.cat(JR.cat("Order ", JR.str(this.orderHistory.getStatus())), " Attempt");
            String textBody = JR.cat(JR.cat(JR.cat("Order attempt: ", JR.str(this.orderHistory.getId())), " Preprocessing by: "), JR.str(this.user.getUserName()));
            BasicEmailInfo basicEmailInfo = ((BasicEmailInfo)(Object)(new StoreEmailInfo(this.storeFrontInterface, subject, textBody)));
            EmailInfo emailInfo = new EmailInfo(basicEmailInfo);
            UserEmailEventNameData userEmailEventNameData = UserEmailEventNameData.getInstance(this.orderHistory.getStatus());
            UserEmailEventHandler userEmailEventHandler = UserEmailEventHandlerSingletons.getInstance().getInstance(this.abeClientInformation, userEmailEventNameData, this.user);
            userEmailEventHandler.receiveEmailInfo(userEmailEventNameData, emailInfo);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "notifyUser", e);
            }
            { JR.Throw(e); return; }
        }
        }
    }
}

