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

    public class PaymentGatewayEntity : AbSqlBean, PaymentGatewayEntityInterface
    {
        public LogUtil logUtil;
        public String tableName;

        public void jfields_PaymentGatewayEntity()
        {
            this.logUtil = LogUtil.getInstance();
            this.tableName = "paymentgateways";
        }
    

        public this() : base(new UserDbInitInfo())
        {
            this.jfields_PaymentGatewayEntity();
        
        this.setTableName(this.tableName);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
        {
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        }
        }
    

        public virtual void add(PaymentGatewayInterface paymentGatewayInterface)
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.putF(this.commonStrings.START, this, "add");
            }
            BasicArrayList vector = new BasicArrayListD();
            vector.add(new PaymentGatewayIdGenerator().getNext());
            vector.addAllList(new PaymentGatewayEncryptedMapping(paymentGatewayInterface).toVector());
            Calendar calendar = Calendar.getInstance();
            String time = JString.newString(JR.toString(JR.boxLong(calendar.getTimeInMillis())));
            vector.add(time);
            vector.add(time);
            base.insert(vector);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.putF(this.commonStrings.END, this, "add");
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
    

        public virtual void update(PaymentGatewayInterface paymentGatewayInterface)
        {
        {
            Calendar calendar = Calendar.getInstance();
            String time = JString.newString(JR.toString(JR.boxLong(calendar.getTimeInMillis())));
            paymentGatewayInterface.setLastModified(time);
            HashMap whereKeyValuePairs = StdUtil.getInstance().createHashMap();
            whereKeyValuePairs.put(JR.toString(StoreFrontData.getInstance().NAME), paymentGatewayInterface.getStoreName());
            whereKeyValuePairs.put(JR.toString(PaymentGatewayData.NAME), paymentGatewayInterface.getName());
            if (whereKeyValuePairs.get(EntryData.getInstance().TIMECREATED) != null)
            {
                { JR.Throw(new JException("Don't update TimeCreated for update")); return; }
            }
            HashMap updateHashMap = new PaymentGatewayEncryptedMapping(paymentGatewayInterface).toHashMap();
            base.updateWhere(whereKeyValuePairs, updateHashMap);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, "update");
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, "update", e);
            }
        }
        }
    

        public virtual PaymentGatewayInterface getPaymentGatewayInterface(String storeName, BasicPaymentType paymentType)
        {
        {
            HashMap paymentGatewayHashMap = StdUtil.getInstance().createHashMap();
            HashMap whereKeyAndValue = StdUtil.getInstance().createHashMap();
            whereKeyAndValue.put(JR.toString(StoreFrontData.getInstance().NAME), storeName);
            whereKeyAndValue.put(JR.toString(PaymentGatewayData.NAME), paymentType.getName());
            paymentGatewayHashMap = base.getRow(whereKeyAndValue);
            if (paymentGatewayHashMap != null)
            {
                String userName = ((String)(Object)(paymentGatewayHashMap.get(JString.toString(UserData.USERNAME))));
                String password = ((String)(Object)(paymentGatewayHashMap.get(JString.toString(UserData.PASSWORD))));
                String special1 = ((String)(Object)(paymentGatewayHashMap.get(JR.toString(PaymentGatewayData.SPECIAL1))));
                String special2 = ((String)(Object)(paymentGatewayHashMap.get(JR.toString(PaymentGatewayData.SPECIAL2))));
                String special3 = ((String)(Object)(paymentGatewayHashMap.get(JR.toString(PaymentGatewayData.SPECIAL3))));
                String special4 = ((String)(Object)(paymentGatewayHashMap.get(JR.toString(PaymentGatewayData.SPECIAL4))));
                String special5 = ((String)(Object)(paymentGatewayHashMap.get(JR.toString(PaymentGatewayData.SPECIAL5))));
                String special6 = ((String)(Object)(paymentGatewayHashMap.get(JR.toString(PaymentGatewayData.SPECIAL6))));
                String special7 = ((String)(Object)(paymentGatewayHashMap.get(JR.toString(PaymentGatewayData.SPECIAL7))));
                String special8 = ((String)(Object)(paymentGatewayHashMap.get(JR.toString(PaymentGatewayData.SPECIAL8))));
                String special9 = ((String)(Object)(paymentGatewayHashMap.get(JR.toString(PaymentGatewayData.SPECIAL9))));
                SuperCrypt superCrypt = new SuperCrypt(PaymentGatewayData.CRYPTNUM);
                paymentGatewayHashMap.put(JString.toString(UserData.USERNAME), superCrypt.decrypt(userName));
                paymentGatewayHashMap.put(JString.toString(UserData.PASSWORD), superCrypt.decrypt(password));
                paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SPECIAL1), superCrypt.decrypt(special1));
                paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SPECIAL2), superCrypt.decrypt(special2));
                paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SPECIAL3), superCrypt.decrypt(special3));
                paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SPECIAL4), superCrypt.decrypt(special4));
                paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SPECIAL5), superCrypt.decrypt(special5));
                paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SPECIAL6), superCrypt.decrypt(special6));
                paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SPECIAL7), superCrypt.decrypt(special7));
                paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SPECIAL8), superCrypt.decrypt(special8));
                paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SPECIAL9), superCrypt.decrypt(special9));
                PaymentGatewayInterface paymentGatewayInterface = new PaymentGatewayInterfaceFactory().getInstance(paymentGatewayHashMap);
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
                {
                    this.logUtil.putF(this.commonStrings.SUCCESS, this, "getPaymentGatewayInterface()");
                }
                return paymentGatewayInterface;
            }
            else
            {
                return new PaymentGatewayInterfaceFactory().getInstance(paymentType);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(JR.cat("Command Failed for paymentType: ", JR.str(paymentType.getName())), this, "getPaymentGatewayInterface", e);
            }
            return null;
        }
        }
    

        public virtual BasicArrayList findPaymentTypeVectorByStore(String storeName)
        {
        {
            BasicArrayList paymentGatewayNameVector = new BasicArrayListD();
            paymentGatewayNameVector = base.getColumnWhere(JR.toString(PaymentGatewayData.NAME), JR.toString(StoreFrontData.getInstance().NAME), storeName);
            if (paymentGatewayNameVector != null)
            {
                BasicArrayList paymentGatewayVector = new BasicArrayListD();
                int32 size = paymentGatewayNameVector.size();
                for (int32 i = 0; i < size; i++)
                {
                    String paymentTypeString = ((String)(Object)(paymentGatewayNameVector.get(i)));
                    BasicPaymentType paymentType = BasicPaymentTypeUtil.getInstance().get(paymentTypeString);
                    paymentGatewayVector.add(paymentType);
                }
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
                {
                    this.logUtil.putF(this.commonStrings.SUCCESS, this, "findPaymentTypeVectorByStore()");
                }
                return paymentGatewayVector;
            }
            else
            {
                return new BasicArrayListD();
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, "findPaymentTypeVectorByStore", e);
            }
            return null;
        }
        }
    

        public virtual void remove(String storeName, BasicPaymentType paymentType)
        {
        {
            HashMap whereHashMap = StdUtil.getInstance().createHashMap();
            whereHashMap.put(JR.toString(StoreFrontData.getInstance().NAME), storeName);
            whereHashMap.put(JR.toString(PaymentGatewayData.NAME), paymentType.getName());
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
    

        public String createTableStatement()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append_(this.tableName);
        stringBuffer.append_(this.sqlStrings.START);
        stringBuffer.append_(JR.toString(PaymentGatewayData.ID));
        stringBuffer.append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL);
        stringBuffer.append_(EntryData.getInstance().ENABLE);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(StoreFrontData.getInstance().NAME);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(PaymentGatewayData.NAME));
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(PaymentData.METHOD);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(PaymentGatewayData.MODE));
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(PaymentGatewayData.TESTPROTOCOL));
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(PaymentGatewayData.TESTSERVER));
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(PaymentGatewayData.TESTPORT));
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(PaymentGatewayData.TESTPATH));
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(PaymentGatewayData.SERVERPROTOCOL));
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(PaymentGatewayData.SERVER));
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(PaymentGatewayData.SERVERPORT));
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(PaymentGatewayData.SERVERPATH));
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(UserData.USERNAME);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(UserData.PASSWORD);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(PaymentGatewayData.TIMEOUT));
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(PaymentGatewayData.PROXYPROTOCOL));
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(PaymentGatewayData.PROXYSERVER));
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(PaymentGatewayData.PROXYPORT));
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(PaymentGatewayData.PROXYPATH));
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(PaymentGatewayData.PROXYUSERNAME));
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(PaymentGatewayData.PROXYPASSWORD));
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(PaymentGatewayData.PROXYTIMEOUT));
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(PaymentGatewayData.SPECIAL1));
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(PaymentGatewayData.SPECIAL2));
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(PaymentGatewayData.SPECIAL3));
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(PaymentGatewayData.SPECIAL4));
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(PaymentGatewayData.SPECIAL5));
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(PaymentGatewayData.SPECIAL6));
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(PaymentGatewayData.SPECIAL7));
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(PaymentGatewayData.SPECIAL8));
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(JR.toString(PaymentGatewayData.SPECIAL9));
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(EntryData.getInstance().LASTMODIFIED);
        stringBuffer.append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_(EntryData.getInstance().TIMECREATED);
        stringBuffer.append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_(this.sqlStrings.PRIMARY_KEY);
        stringBuffer.append_(JR.toString(PaymentGatewayData.ID));
        stringBuffer.append_(this.sqlStrings.END);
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

