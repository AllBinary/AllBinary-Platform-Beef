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

    public class TransactionEntity : AbSqlBean, TransactionEntityInterface
    {
        public LogUtil logUtil;
        public String tableName;

        public void jfields_TransactionEntity()
        {
            this.logUtil = LogUtil.getInstance();
            this.tableName = "vtrans";
        }
    

        public this() : base(new UserDbInitInfo())
        {
            this.jfields_TransactionEntity();
        
        this.setTableName(this.tableName);
        }
    

        public virtual void remove(String userName, String orderNumber)
        {
        {
            HashMap whereHashMap = StdUtil.getInstance().createHashMap();
            whereHashMap.put(OrderData.ID, ((String)(Object)(orderNumber)));
            whereHashMap.put(UserData.USERNAME, userName);
            base.deleteWhere(whereHashMap);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, "remove");
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, "remove", e);
            }
        }
        }
    

        public virtual void add(String userName, String orderNumber, PaymentTransactionInterface paymentTransactionInterface)
        {
        {
            BasicArrayList values = new BasicArrayListD();
            values.add(orderNumber);
            values.add(userName);
            values.addAllList(paymentTransactionInterface.toVector());
            Calendar calendar = Calendar.getInstance();
            String time = JString.newString(JR.toString(JR.boxLong(calendar.getTimeInMillis())));
            values.add(time);
            values.add(time);
            base.insert(values);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, "add");
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, "add", e);
            }
        }
        }
    

        public String createTableStatement()
        {
        PaymentTransactionKeysFactory paymentTransactionKeysFactory = PaymentTransactionKeysFactory.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append_(this.tableName);
        stringBuffer.append_(this.sqlStrings.START);
        stringBuffer.append_(OrderData.ID).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(UserData.USERNAME).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.TRXTYPE)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.TENDER)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.ACCT)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.EXPDATE)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.AMT)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.AUTHCODE)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.MICR)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.CHECKNUM)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.NAME)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.STREET)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.CITY)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.STATE)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.ZIP)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.DL)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.EMAIL)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.COMMENT1)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.COMMENT2)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.ORIGID)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.PONUM)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.DESC)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.DESC1TO4)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.INVNUM)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.SHIPTOZIP)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.SWIPE)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.TAXAMT)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.COMMCARD)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.DUTYAMT)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.FREIGHTAMT)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.ORDERDATE)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.TAXEXEMPT)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.COUNTRYCODE)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.CUSTCODE)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.CVV2)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.ABA)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.ACCTTYPE)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.DISCOUNT)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.FIRSTNAME)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.LASTNAME)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.SHIPFROMZIP)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.PRENOTE)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.CHKTYPE)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.DOB)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.PHONENUM)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.SS)).append_(" VARCHAR(30) NOT NULL,").append_(JR.toString(paymentTransactionKeysFactory.COMPANYNAME)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.COUNTRY)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.SHIPTOCITY)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.SHIPTOFIRSTNAME)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.SHIPTOLASTNAME)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.SHIPTOSTATE)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.SHIPTOSTREET)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.SPECIAL1)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.SPECIAL2)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.SPECIAL3)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(EntryData.getInstance().LASTMODIFIED).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(EntryData.getInstance().TIMECREATED).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(this.sqlStrings.PRIMARY_KEY).append_(OrderData.ID).append_(this.sqlStrings.END);
        return JR.toString(stringBuffer);
        }
    

        public virtual String createTable()
        {
        return base.createTable(this.createTableStatement());
        }
    

        public override String dropTable()
        {
        return base.dropTable();
        }
    }
}

