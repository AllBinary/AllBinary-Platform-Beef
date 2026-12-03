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

    public class TransactionResultEntity : AbSqlBean, TransactionResultEntityInterface
    {
        public LogUtil logUtil;
        public String tableName;

        public void jfields_TransactionResultEntity()
        {
            this.logUtil = LogUtil.getInstance();
            this.tableName = "vresults";
        }
    

        public this() : base(new UserDbInitInfo())
        {
            this.jfields_TransactionResultEntity();
        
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
    

        public virtual void add(String userName, String orderNumber, TransactionResultInterface transactionResultInterface)
        {
        {
            BasicArrayList values = new BasicArrayListD();
            values.add(orderNumber);
            values.add(userName);
            values.addAllList(transactionResultInterface.getValues());
            Calendar calendar = Calendar.getInstance();
            String time = JR.toString(JR.boxLong(calendar.getTimeInMillis()));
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
    

        public virtual TransactionResultInterface getTransactionResultInterface(String orderNumber)
        {
        {
            HashMap resultHashMap = StdUtil.getInstance().createHashMap();
            HashMap updateKeyAndValue = StdUtil.getInstance().createHashMap();
            updateKeyAndValue.put(OrderData.ID, orderNumber);
            resultHashMap = base.getRow(updateKeyAndValue);
            if (resultHashMap != null)
            {
                TransactionResult transactionResult = new TransactionResult(resultHashMap);
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
                {
                    this.logUtil.putF(this.commonStrings.SUCCESS, this, "getTransactionResultInterface");
                }
                return ((TransactionResultInterface)(Object)(transactionResult));
            }
            else
            {
                return null;
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, "getTransactionResultInterface", e);
            }
            return null;
        }
        }
    

        public String createTableStatement()
        {
        PaymentTransactionKeysFactory paymentTransactionKeysFactory = PaymentTransactionKeysFactory.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.CREATE_TABLE).append_(this.tableName).append_(this.sqlStrings.START).append_(OrderData.ID).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(UserData.USERNAME).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(paymentTransactionKeysFactory.RESULT)).append_(this.sqlTypeStrings.MAX_INT_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.PNREF)).append_(this.sqlTypeStrings.TWELVE_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(paymentTransactionKeysFactory.RESPMSG)).append_(this.sqlTypeStrings.BLOB_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.AUTHCODE)).append_(this.sqlTypeStrings.SIX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.AVSADDR)).append_(this.sqlTypeStrings.ONE_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(paymentTransactionKeysFactory.AVSZIP)).append_(this.sqlTypeStrings.ONE_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.ORIGRESULT)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.STATUS)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(paymentTransactionKeysFactory.FRAUDCODE)).append_(this.sqlTypeStrings.TWO_INT_NOT_NULL);
        stringBuffer.append_(JR.toString(paymentTransactionKeysFactory.FRAUDMSG)).append_(this.sqlTypeStrings.MAX_INT_NOT_NULL);
        stringBuffer.append_(JR.toString(paymentTransactionKeysFactory.ERRCODE)).append_(this.sqlTypeStrings.MAX_INT_NOT_NULL);
        stringBuffer.append_(JR.toString(paymentTransactionKeysFactory.SCORE)).append_(this.sqlTypeStrings.THREE_INT_NOT_NULL);
        stringBuffer.append_(JR.toString(paymentTransactionKeysFactory.REASON1)).append_(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.REASON2)).append_(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.REASON3));
        stringBuffer.append_(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.EXCEPTION1)).append_(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.EXCEPTION2)).append_(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.EXCEPTION3)).append_(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.EXCEPTION4)).append_(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.EXCEPTION5)).append_(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.EXCEPTION6)).append_(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_(JR.toString(paymentTransactionKeysFactory.EXCEPTION7)).append_(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_(EntryData.getInstance().LASTMODIFIED).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(EntryData.getInstance().TIMECREATED).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(this.sqlStrings.PRIMARY_KEY).append_(OrderData.ID).append_(this.sqlStrings.END);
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

