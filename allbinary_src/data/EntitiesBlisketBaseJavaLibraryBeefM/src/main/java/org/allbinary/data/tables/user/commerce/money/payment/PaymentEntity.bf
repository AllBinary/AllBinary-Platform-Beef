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

    public class PaymentEntity : AbSqlBean, PaymentEntityInterface
    {
        public LogUtil logUtil;
        public String tableName;

        public void jfields_PaymentEntity()
        {
            this.logUtil = LogUtil.getInstance();
            this.tableName = "payment";
        }
    

        public this() : base(new UserDbInitInfo())
        {
            this.jfields_PaymentEntity();
        
        this.setTableName(this.tableName);
        }
    

        public virtual String getLastId(String userName)
        {
        return base.getLargestIntegerInColumnWhere(PaymentData.ID, UserData.USERNAME, userName);
        }
    

        public virtual void setDefault(String userName, Object index)
        {
        {
            HashMap updateKeyAndValue = StdUtil.getInstance().createHashMap();
            HashMap whereKeyAndValue = StdUtil.getInstance().createHashMap();
            whereKeyAndValue.put(UserData.USERNAME, userName);
            PaymentInterface paymentInterface = this.getDefault(userName);
            if (paymentInterface != null)
            {
                updateKeyAndValue.put(EntryData.getInstance().DEFAULT, StringUtil.getInstance().EMPTY_STRING);
                whereKeyAndValue.put(PaymentData.ID, paymentInterface.getId());
                base.updateWhere(whereKeyAndValue, updateKeyAndValue);
            }
            updateKeyAndValue.put(EntryData.getInstance().DEFAULT, EntryData.getInstance().DEFAULT);
            whereKeyAndValue.put(PaymentData.ID, JR.toString(index));
            base.updateWhere(whereKeyAndValue, updateKeyAndValue);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, "setDefault");
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, "setDefault", e);
            }
        }
        }
    

        public virtual BasicArrayList get(String userName)
        {
        {
            BasicArrayList paymentVector = new BasicArrayListD();
            HashMap keyAndValue = StdUtil.getInstance().createHashMap();
            keyAndValue.put(UserData.USERNAME, userName);
            BasicArrayList paymentList = base.getRows(keyAndValue);
            int32 size = paymentList.size();
            for (int32 index = 0; index < size; index++)
            {
                HashMap paymentHashMap = ((HashMap)(Object)(paymentList.get(index)));
                Payment payment = new Payment(paymentHashMap);
                if (payment != null)
                {
                    paymentVector.add(payment);
                }
            }
            return paymentVector;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
        }
        }
    

        public virtual PaymentInterface getDefault(String userName)
        {
        {
            HashMap paymentHashMap = StdUtil.getInstance().createHashMap();
            HashMap updateKeyAndValue = StdUtil.getInstance().createHashMap();
            updateKeyAndValue.put(EntryData.getInstance().DEFAULT, EntryData.getInstance().DEFAULT);
            updateKeyAndValue.put(UserData.USERNAME, userName);
            paymentHashMap = base.getRow(updateKeyAndValue);
            if (paymentHashMap != null)
            {
                Payment payment = new Payment(paymentHashMap);
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
                {
                    this.logUtil.putF(this.commonStrings.SUCCESS, this, "getDefault");
                }
                return ((PaymentInterface)(Object)(payment));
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
                this.logUtil.put(this.commonStrings.FAILURE, this, "getDefault", e);
            }
            return null;
        }
        }
    

        public virtual void remove(String userName, Object index)
        {
        {
            HashMap whereHashMap = StdUtil.getInstance().createHashMap();
            whereHashMap.put(UserData.USERNAME, userName);
            whereHashMap.put(PaymentData.ID, ((String)(Object)(JR.toString(index))));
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
    

        public virtual void add(String userName, PaymentInterface paymentInterface)
        {
        {
            BasicArrayList vector = new BasicArrayListD();
            vector.add(new PaymentIdGenerator().getNext());
            vector.add(userName);
            vector.add(StringUtil.getInstance().EMPTY_STRING);
            vector.add(paymentInterface.getName());
            vector.add(paymentInterface.getType());
            vector.add(paymentInterface.getExpiration());
            int32 random = new Random().nextInt(SuperCrypt.KEYMAX);
            vector.add(new SuperCrypt(random).encrypt(paymentInterface.getNumber()));
            vector.add(JR.toString(JR.boxInteger(random)));
            Calendar calendar = Calendar.getInstance();
            String time = JString.newString(JR.toString(JR.boxLong(calendar.getTimeInMillis())));
            vector.add(time);
            base.insert(vector);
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
        EntryData entryData = EntryData.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.CREATE_TABLE).append_(this.tableName).append_(this.sqlStrings.START).append_(PaymentData.ID).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL).append_(UserData.USERNAME).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(entryData.DEFAULT).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(PaymentData.NAME).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(PaymentData.TYPE).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(PaymentData.EXPIRATION).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(PaymentData.NUMBER).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(entryData.ENCRYPTION).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(entryData.TIMECREATED).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(this.sqlStrings.PRIMARY_KEY).append_(PaymentData.ID).append_(this.sqlStrings.END);
        return JR.toString(stringBuffer);
        }
    

        public virtual String createTable()
        {
        return base.createTable(this.createTableStatement());
        }
    

        public virtual String drop()
        {
        return base.dropTable();
        }
    

        public override void insert(BasicArrayList values)
        {
        base.insert(values);
        }
    

        public override String dropTable()
        {
        return base.dropTable();
        }
    }
}

