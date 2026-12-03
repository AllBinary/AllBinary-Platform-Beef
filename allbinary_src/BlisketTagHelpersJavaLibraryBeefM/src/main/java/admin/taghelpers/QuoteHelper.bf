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

    public class QuoteHelper : BasicTable
    {
        public LogUtil logUtil;
        public AbeClientInformationInterface abeClientInformation;
        public WeblisketSession weblisketSession;
        public StoreFrontInterface storeFrontInterface;
        public Portion portion;

        public void jfields_QuoteHelper()
        {
            this.logUtil = LogUtil.getInstance();
            this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance();
        }
    

        public this(HashMap hashMap, PageContext pageContext)
        {
            this.jfields_QuoteHelper();
        String storeName = ((String)(Object)(hashMap.get(StoreFrontData.getInstance().NAME)));
        if (storeName != null)
        {
            this.storeFrontInterface = StoreFrontFactory.getInstance(storeName);
        }
        else
        {
            this.storeFrontInterface = new StoreFront();
        }
        this.weblisketSession = new WeblisketSession(hashMap, pageContext);
        this.portion = new Portion(hashMap);
        }
    

        public void emailUser(QuoteRequest quoteRequest)
        {
        UserInterface user = UserEntityFactory.getInstance().getUser(quoteRequest.getUserName());
        String userEmailSubject = "Quote Request Receipt";
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("This is just a verification email. ");
        stringBuffer.append_("We usually respond to quote request within 24 hours.");
        stringBuffer.append_("\n\nThank You For Your Business.");
        String userEmailTextBody = JR.toString(stringBuffer);
        BasicEmailInfo basicEmailInfo = ((BasicEmailInfo)(Object)(new StoreEmailInfo(this.storeFrontInterface, userEmailSubject, userEmailTextBody)));
        EmailInfo emailInfo = new EmailInfo(basicEmailInfo);
        UserEmailEventHandler userEmailEventHandler = UserEmailEventHandlerSingletons.getInstance().getInstance(this.abeClientInformation, UserEmailEventNameData.QUOTEREQUEST, user);
        userEmailEventHandler.receiveEmailInfo(UserEmailEventNameData.QUOTEREQUEST, emailInfo);
        }
    

        public void emailAdmins(QuoteRequest quoteRequest)
        {
        String adminEmailSubject = "Quote Request";
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("\nUserName: ");
        stringBuffer.append_(quoteRequest.getUserName());
        stringBuffer.append_("\nProject Info: \n");
        stringBuffer.append_(quoteRequest.getProjectInfo());
        stringBuffer.append_("\nUser Comments: \n");
        stringBuffer.append_(quoteRequest.getUserComments());
        stringBuffer.append_("\nBudget: \n");
        stringBuffer.append_(quoteRequest.getBudget());
        stringBuffer.append_("\nTime Frame: \n");
        stringBuffer.append_(quoteRequest.getTimeFrame());
        stringBuffer.append_("\nComments: \n");
        stringBuffer.append_(quoteRequest.getComments());
        String adminEmailTextBody = JR.toString(stringBuffer);
        BasicEmailInfo basicEmailInfo = ((BasicEmailInfo)(Object)(new StoreEmailInfo(this.storeFrontInterface, adminEmailSubject, adminEmailTextBody)));
        EmailInfo emailInfo = new EmailInfo(basicEmailInfo);
        UserEmailEventHandler storeAdminUserEmailEventHandler = AdminUserEmailEventHandlerSingletons.getInstance().getInstance(this.abeClientInformation, UserEmailEventNameData.QUOTEREQUEST);
        UserEmailEventHandler adminUserEmailEventHandler = StoreAdminUserEmailEventHandlerSingletons.getInstance().getInstance(UserEmailEventNameData.QUOTEREQUEST, this.abeClientInformation, this.storeFrontInterface);
        storeAdminUserEmailEventHandler.receiveEmailInfo(UserEmailEventNameData.QUOTEREQUEST, emailInfo);
        adminUserEmailEventHandler.receiveEmailInfo(UserEmailEventNameData.QUOTEREQUEST, emailInfo);
        }
    

        public virtual String email()
        {
        {
            QuoteRequestEntity quoteRequestEntity = QuoteRequestEntityFactory.getInstance().getQuoteRequestEntityInstance();
            String userName = this.weblisketSession.getUserName();
            BasicArrayList vector = quoteRequestEntity.getIds(userName);
            int32 id = 0;
            int32 size = vector.size();
            for (int32 index = 0; index < size; index++)
            {
                int32 nextId = JR.intValue((((Object)(vector.get(index)))));
                if (id < nextId)
                {
                    id = nextId;
                }
            }
            QuoteRequest quoteRequest = quoteRequestEntity.get(userName, id);
            if (quoteRequest != null)
            {
                this.emailUser(quoteRequest);
                this.emailAdmins(quoteRequest);
                return "Thank You For Your Business.<p/>";
            }
            else
            {
                { JR.Throw(new JException("No Quote Request")); return default; }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, "email", e);
            }
            return "Thank You For Your Business.<p>";
        }
        }
    

        public override String drop()
        {
        {
            String success = QuoteRequestEntityFactory.getInstance().getQuoteRequestEntityInstance().dropTable();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, this.commonStrings.DROP);
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to drop QuoteRequest table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e);
            }
            return error;
        }
        }
    

        public override String create()
        {
        {
            String success = QuoteRequestEntityFactory.getInstance().getQuoteRequestEntityInstance().createTable();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "create()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to create new QuoteRequest table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "create()", e);
            }
            return error;
        }
        }
    

        public override String restore()
        {
        {
            String success = "Restore Successful";
            String result = AbSqlTableUtil.getInstance().restoreTable(QuoteRequestEntityFactory.getInstance().getQuoteRequestEntityInstance(), this.portion);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "restore()");
            }
            return result;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to restore backup";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "restore()", e);
            }
            return error;
        }
        }
    

        public override String backup()
        {
        {
            String success = "Restore Successful";
            String result = AbSqlTableUtil.getInstance().backupTable(QuoteRequestEntityFactory.getInstance().getQuoteRequestEntityInstance());
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "backup()");
            }
            return result;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to make backup";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "backup()", e);
            }
            return error;
        }
        }
    }
}

