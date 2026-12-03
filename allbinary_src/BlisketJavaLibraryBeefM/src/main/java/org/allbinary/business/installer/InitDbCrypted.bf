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

    public class InitDbCrypted : AbDatabaseManagement
    {
        public LogUtil logUtil;
        public UserDbInitInfo userDbInitInfo;
        public InventoryDbInitInfo inventoryDbInitInfo;
        public HistoryDbInitInfo historyDbInitInfo;
        public StaticPagesDbInitInfo staticpagesDbInitInfo;
        public LogDbInitInfo logDbInitInfo;
        public String SQL_FILE;

        public void jfields_InitDbCrypted()
        {
            this.logUtil = LogUtil.getInstance();
            this.SQL_FILE = "initWeblisket.sql";
        }
    

        public this(DatabaseConnectionInfoInterface databaseConnectionInfoInterface) : base(((DbConnectionInfo)(Object)(databaseConnectionInfoInterface)))
        {
            this.jfields_InitDbCrypted();
        
        }
    

        public virtual Object addUsers()
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, this.METHOD_ADD_USERS);
            this.userDbInitInfo = new UserDbInitInfo();
            this.inventoryDbInitInfo = new InventoryDbInitInfo();
            this.historyDbInitInfo = new HistoryDbInitInfo();
            this.staticpagesDbInitInfo = new StaticPagesDbInitInfo();
            this.logDbInitInfo = new LogDbInitInfo();
            String CUSTOMERDB = this.userDbInitInfo.getName();
            String CUSTOMERDBUSER = this.userDbInitInfo.getUserName();
            String CUSTOMERDBPASSWORD = this.userDbInitInfo.getPassword();
            if (!(this.addDbUser(CUSTOMERDB, CUSTOMERDBUSER, CUSTOMERDBPASSWORD)))
            {
                this.logUtil.putF(JR.cat(JR.str(this.UNABLE_TO_CREATE_USER), JR.str(CUSTOMERDBUSER)), this, this.METHOD_ADD_USERS);
                return false;
            }
            String INVENTORYDB = this.inventoryDbInitInfo.getName();
            String INVENTORYDBUSER = this.inventoryDbInitInfo.getUserName();
            String INVENTORYDBPASSWORD = this.inventoryDbInitInfo.getPassword();
            if (!(this.addDbUser(INVENTORYDB, INVENTORYDBUSER, INVENTORYDBPASSWORD)))
            {
                this.logUtil.putF(JR.cat(JR.str(this.UNABLE_TO_CREATE_USER), JR.str(INVENTORYDBUSER)), this, this.METHOD_ADD_USERS);
                return false;
            }
            String HISTORYDB = this.historyDbInitInfo.getName();
            String HISTORYDBUSER = this.historyDbInitInfo.getUserName();
            String HISTORYDBPASSWORD = this.historyDbInitInfo.getPassword();
            if (!(this.addDbUser(HISTORYDB, HISTORYDBUSER, HISTORYDBPASSWORD)))
            {
                this.logUtil.putF(JR.cat(JR.str(this.UNABLE_TO_CREATE_USER), JR.str(HISTORYDBUSER)), this, this.METHOD_ADD_USERS);
                return false;
            }
            String STATICPAGESDB = this.staticpagesDbInitInfo.getName();
            String STATICPAGESDBUSER = this.staticpagesDbInitInfo.getUserName();
            String STATICPAGESDBPASSWORD = this.staticpagesDbInitInfo.getPassword();
            if (!(this.addDbUser(STATICPAGESDB, STATICPAGESDBUSER, STATICPAGESDBPASSWORD)))
            {
                this.logUtil.putF(JR.cat(JR.str(this.UNABLE_TO_CREATE_USER), JR.str(STATICPAGESDBUSER)), this, this.METHOD_ADD_USERS);
                return false;
            }
            String LOGDB = this.logDbInitInfo.getName();
            String LOGDBUSER = this.logDbInitInfo.getUserName();
            String LOGDBPASSWORD = this.logDbInitInfo.getPassword();
            if (!(this.addDbUser(LOGDB, LOGDBUSER, LOGDBPASSWORD)))
            {
                this.logUtil.putF(JR.cat(JR.str(this.UNABLE_TO_CREATE_USER), JR.str(LOGDBUSER)), this, this.METHOD_ADD_USERS);
                return false;
            }
            this.logUtil.putF(this.commonStrings.END, this, this.METHOD_ADD_USERS);
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.METHOD_ADD_USERS, e);
            return true;
        }
        }
    

        public virtual Object addDatabases()
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, this.METHOD_ADD_DATABASES);
            this.userDbInitInfo = new UserDbInitInfo();
            this.inventoryDbInitInfo = new InventoryDbInitInfo();
            this.historyDbInitInfo = new HistoryDbInitInfo();
            this.staticpagesDbInitInfo = new StaticPagesDbInitInfo();
            this.logDbInitInfo = new LogDbInitInfo();
            String CUSTOMERDB = this.userDbInitInfo.getName();
            if (!(this.addDb(CUSTOMERDB)))
            {
                this.logUtil.putF(JR.cat(JR.str(this.UNABLE_TO_CREATE_DATABASE), JR.str(CUSTOMERDB)), this, this.METHOD_ADD_DATABASES);
                return false;
            }
            String INVENTORYDB = this.inventoryDbInitInfo.getName();
            if (!(this.addDb(INVENTORYDB)))
            {
                this.logUtil.putF(JR.cat(JR.str(this.UNABLE_TO_CREATE_DATABASE), JR.str(INVENTORYDB)), this, this.METHOD_ADD_DATABASES);
                return false;
            }
            String HISTORYDB = this.historyDbInitInfo.getName();
            if (!(this.addDb(HISTORYDB)))
            {
                this.logUtil.putF(JR.cat(JR.str(this.UNABLE_TO_CREATE_DATABASE), JR.str(HISTORYDB)), this, this.METHOD_ADD_DATABASES);
                return false;
            }
            String STATICPAGESDB = this.staticpagesDbInitInfo.getName();
            if (!(this.addDb(STATICPAGESDB)))
            {
                this.logUtil.putF(JR.cat(JR.str(this.UNABLE_TO_CREATE_DATABASE), JR.str(STATICPAGESDB)), this, this.METHOD_ADD_DATABASES);
                return false;
            }
            String LOGDB = this.logDbInitInfo.getName();
            if (!(this.addDb(LOGDB)))
            {
                this.logUtil.putF(JR.cat(JR.str(this.UNABLE_TO_CREATE_DATABASE), JR.str(LOGDB)), this, this.METHOD_ADD_DATABASES);
                return false;
            }
            AbFile file = FileFactory.getInstance().getInstance(this.SQL_FILE);
            file.createNewFile();
            AbDataOutputStream idOutData = DataOutputStreamFactory.getInstance().getInstanceForAbFile(file);
            idOutData.writeBytes(JR.toString(this.sqlCommandLog));
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.METHOD_ADD_DATABASES, e);
            return true;
        }
        }
    

        public virtual Object addTables()
        {
        {
            StringMaker stringBuffer = new StringMaker();
            this.logUtil.putF(this.commonStrings.START, this, this.METHOD_ADD_TABLES);
            stringBuffer.append_(UserEntityFactory.getInstance().createTable());
            stringBuffer.append_(StoreFrontsEntityFactory.getInstance().getStoreFrontsEntityInstance().createTable());
            stringBuffer.append_(BillingAddressesEntityFactory.getInstance().getInstance(this.stringUtil.EMPTY_STRING).createTable());
            stringBuffer.append_(ShippingAddressesEntityFactory.getInstance().getInstance(this.stringUtil.EMPTY_STRING).createTable());
            stringBuffer.append_(PaymentEntityFactory.getInstance().getPaymentEntityInstance().createTable());
            stringBuffer.append_(QuoteRequestEntityFactory.getInstance().getQuoteRequestEntityInstance().createTable());
            stringBuffer.append_(OrderHistoryEntityFactory.getInstance().createTable());
            stringBuffer.append_(OrderItemsEntityFactory.getInstance().createTable());
            stringBuffer.append_(TransactionEntityFactory.getInstance().getTransactionEntityInstance().createTable());
            stringBuffer.append_(TransactionResultEntityFactory.getInstance().getTransactionResultEntityInstance().createTable());
            stringBuffer.append_(PaymentGatewayEntityFactory.getInstance().createTable());
            stringBuffer.append_(InventoryEntityFactory.getInstance().getInventoryEntityInstance().createTable());
            stringBuffer.append_(new InitInfoEntity().createTable());
            stringBuffer.append_(LogTableEntityFactory.getInstance().getLogTableEntityInstance().createTable());
            stringBuffer.append_(StaticPagesEntityFactory.getInstance().getStaticPagesEntityInstance().createTable());
            stringBuffer.append_(TransformInfoEntityBuilder.getInstance().createTable());
            this.logUtil.putF(JR.cat(JR.str(this.ADD_TABLES_RESULTS_LABEL), JR.str(JR.toString(stringBuffer))), this, this.METHOD_ADD_TABLES);
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.METHOD_ADD_TABLES, e);
            return false;
        }
        }
    }
}

