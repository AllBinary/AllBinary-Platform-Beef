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

    public class StoreFrontsRequestHelper : ModifyTable
    {
        public LogUtil logUtil;
        public AbeClientInformationInterface abeClientInformation;
        public PageContext pageContext;
        public HttpServletRequest request;
        public WeblisketSession weblisketSession;
        public String storeName;
        public StoreFrontInterface modifyingStoreFrontInterface;
        public Portion portion;

        public void jfields_StoreFrontsRequestHelper()
        {
            this.logUtil = LogUtil.getInstance();
            this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance();
        }
    

        public this(HashMap hashMap, PageContext pageContext)
        {
            this.jfields_StoreFrontsRequestHelper();
        this.pageContext = pageContext;
        this.request = ((HttpServletRequest)(Object)(pageContext.getRequest()));
        this.weblisketSession = new WeblisketSession(hashMap, pageContext);
        this.portion = new Portion(hashMap);
        this.getFormData();
        }
    

        public void getFormData()
        {
        this.storeName = this.weblisketSession.getStoreName();
        this.modifyingStoreFrontInterface = ((StoreFrontInterface)(Object)(new StoreFront(this.request)));
        }
    

        public override String update()
        {
        {
            String success = "Updated Successfully";
            HashMap hashMapData = this.modifyingStoreFrontInterface.toHashMap();
            StoreFrontsEntityFactory.getInstance().getStoreFrontsEntityInstance().update(hashMapData);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "update()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to update storefronts table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e);
            }
            return error;
        }
        }
    

        public virtual void sendStoreCreatedEmails()
        {
        String storeManagerEmailSubject = JR.cat("Store Manager Nofification For Store: ", JR.str(this.modifyingStoreFrontInterface.getName()));
        String adminEmailSubject = JR.cat("Admin Notification For Store: ", JR.str(this.modifyingStoreFrontInterface.getName()));
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("Store Created: ");
        stringBuffer.append_(this.modifyingStoreFrontInterface.getName());
        stringBuffer.append_("\n\n");
        stringBuffer.append_("Click here for the Admin Interface:\n");
        stringBuffer.append_(this.modifyingStoreFrontInterface.getCurrentHomeHostName());
        stringBuffer.append_("/admin/login.jsp\n\n");
        stringBuffer.append_("Goto Your Store:\n");
        stringBuffer.append_(this.modifyingStoreFrontInterface.getCurrentHomeHostName());
        stringBuffer.append_(this.modifyingStoreFrontInterface.getName());
        stringBuffer.append_("/index.jsp");
        stringBuffer.append_("\n\n");
        stringBuffer.append_("UserName: ");
        stringBuffer.append_(this.weblisketSession.getUserName());
        String adminEmailTextBody = JR.toString(stringBuffer);
        BasicEmailInfo adminBasicEmailInfo = ((BasicEmailInfo)(Object)(new AdminEmailInfo(adminEmailSubject, adminEmailTextBody)));
        BasicEmailInfo storeAdminBasicEmailInfo = ((BasicEmailInfo)(Object)(new StoreEmailInfo(this.modifyingStoreFrontInterface, storeManagerEmailSubject, adminEmailTextBody)));
        EmailInfo storeAdminEmailInfo = new EmailInfo(storeAdminBasicEmailInfo);
        EmailInfo adminEmailInfo = new EmailInfo(adminBasicEmailInfo);
        UserEmailEventHandler adminUserEmailEventHandler = AdminUserEmailEventHandlerSingletons.getInstance().getInstance(this.abeClientInformation, UserEmailEventNameData.STORECREATED);
        UserEmailEventHandler storeAdminUserEmailEventHandler = StoreAdminUserEmailEventHandlerSingletons.getInstance().getInstance(UserEmailEventNameData.STORECREATED, this.abeClientInformation, this.modifyingStoreFrontInterface);
        storeAdminUserEmailEventHandler.receiveEmailInfo(UserEmailEventNameData.STORECREATED, storeAdminEmailInfo);
        adminUserEmailEventHandler.receiveEmailInfo(UserEmailEventNameData.STORECREATED, adminEmailInfo);
        }
    

        public virtual String install()
        {
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("Intall StoreFront Successfully: ");
            stringBuffer.appendint(this.portion.getCurrent().intValue());
            stringBuffer.append_(" of ");
            stringBuffer.appendint(this.portion.getTotal().intValue());
            String success = JR.toString(stringBuffer);
            this.modifyingStoreFrontInterface.install(this.portion.getCurrent().intValue(), this.portion.getTotal().intValue());
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "install()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to Install storefront";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "install()", e);
            }
            return error;
        }
        }
    

        public override String insert()
        {
        {
            String success = "Added Successfully";
            BasicArrayList values = this.modifyingStoreFrontInterface.toVector();
            StoreFrontsEntityFactory.getInstance().getStoreFrontsEntityInstance().insert(values);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "insert()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to add storefront";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "insert()", e);
            }
            return error;
        }
        }
    

        public override String delete_()
        {
        {
            String success = "Delete Successfully";
            StoreFrontsEntityFactory.getInstance().getStoreFrontsEntityInstance().delete_(this.storeName);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "delete()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to delete storefronts table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "delete()", e);
            }
            return error;
        }
        }
    }
}

