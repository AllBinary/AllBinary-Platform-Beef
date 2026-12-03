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

    public class StreetAddressesEntity : AbSqlBean, StreetAddressesEntityInterface
    {
        public LogUtil logUtil;
        public String userName;

        public void jfields_StreetAddressesEntity()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this() : base(new UserDbInitInfo())
        {
            this.jfields_StreetAddressesEntity();
        
        }
    

        public this(String userName) : base(new UserDbInitInfo())
        {
            this.jfields_StreetAddressesEntity();
        
        this.userName = userName;
        }
    

        public virtual void remove(Object index)
        {
        {
            HashMap whereHashMap = StdUtil.getInstance().createHashMap();
            whereHashMap.put(UserData.USERNAME, this.userName);
            whereHashMap.put(StreetAddressData.ID, ((String)(Object)(JR.toString(index))));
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
    

        public virtual void add(StreetAddress address)
        {
        this.add(address, TableDataFactory.getInstance().INTEGER_MAX_VALUE_STRING);
        }
    

        public void add(StreetAddress address, String index)
        {
        {
            BasicArrayList values = new BasicArrayListD();
            values.add(index);
            values.add(this.userName);
            values.add(StringUtil.getInstance().EMPTY_STRING);
            values.add(address.getName());
            values.add(address.getStreet());
            values.add(address.getCity());
            values.add(address.getState());
            values.add(address.getCode());
            values.add(address.getCountry());
            Calendar calendar = Calendar.getInstance();
            String time = JString.newString(JR.toString(JR.boxLong(calendar.getTimeInMillis())));
            values.add(time);
            base.insert(values);
            this.setDefault(this.getLastId());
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
    

        public virtual void update(StreetAddress address)
        {
        {
            HashMap addressHashMap = address.toHashMap();
            HashMap whereKeyValuePairs = StdUtil.getInstance().createHashMap();
            whereKeyValuePairs.put(StreetAddressData.ID, address.getId());
            whereKeyValuePairs.put(UserData.USERNAME, this.userName);
            base.updateWhere(whereKeyValuePairs, addressHashMap);
            this.setDefault(address.getId());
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
                this.logUtil.put(this.commonStrings.FAILURE, this, "add", e);
            }
        }
        }
    

        public virtual String getLastId()
        {
        return base.getLargestIntegerInColumnWhere(StreetAddressData.ID, UserData.USERNAME, this.userName);
        }
    

        public virtual BasicArrayList get()
        {
        {
            BasicArrayList streetAddressVector = new BasicArrayListD();
            HashMap keyAndValue = StdUtil.getInstance().createHashMap();
            keyAndValue.put(UserData.USERNAME, this.userName);
            BasicArrayList addressList = base.getRows(keyAndValue);
            int32 size = addressList.size();
            for (int32 index = 0; index < size; index++)
            {
                HashMap addressHashMap = ((HashMap)(Object)(addressList.get(index)));
                StreetAddress streetAddress = new StreetAddress(addressHashMap);
                if (streetAddress != null)
                {
                    streetAddressVector.add(streetAddress);
                }
            }
            return streetAddressVector;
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
    

        public virtual StreetAddress get(Object index)
        {
        {
            HashMap keyAndValue = StdUtil.getInstance().createHashMap();
            keyAndValue.put(UserData.USERNAME, this.userName);
            keyAndValue.put(StreetAddressData.ID, JR.toString(index));
            HashMap addressHashMap = base.getRow(keyAndValue);
            if (addressHashMap != null)
            {
                return new StreetAddress(addressHashMap);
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
                this.logUtil.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
        }
        }
    

        public virtual StreetAddress getDefault()
        {
        {
            HashMap addressHashMap = StdUtil.getInstance().createHashMap();
            HashMap updateKeyAndValue = StdUtil.getInstance().createHashMap();
            updateKeyAndValue.put(StreetAddressData.DEFAULT, StreetAddressData.DEFAULT);
            updateKeyAndValue.put(UserData.USERNAME, this.userName);
            addressHashMap = base.getRow(updateKeyAndValue);
            if (addressHashMap != null)
            {
                StreetAddress streetAddress = new StreetAddress(addressHashMap);
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
                {
                    this.logUtil.putF(this.commonStrings.SUCCESS, this, "getDefault");
                }
                return streetAddress;
            }
            else
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
                {
                    this.logUtil.putF("No Default Address Found", this, "getDefault");
                }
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
    

        public virtual void setDefault(String value)
        {
        {
            HashMap updateKeyAndValue = StdUtil.getInstance().createHashMap();
            HashMap whereKeyAndValue = StdUtil.getInstance().createHashMap();
            whereKeyAndValue.put(UserData.USERNAME, this.userName);
            StreetAddress streetAddress = this.getDefault();
            if (streetAddress != null)
            {
                updateKeyAndValue.put(StreetAddressData.DEFAULT, StringUtil.getInstance().EMPTY_STRING);
                whereKeyAndValue.put(StreetAddressData.ID, streetAddress.getId());
                base.updateWhere(whereKeyAndValue, updateKeyAndValue);
            }
            whereKeyAndValue.put(StreetAddressData.ID, value);
            updateKeyAndValue.put(StreetAddressData.DEFAULT, StreetAddressData.DEFAULT);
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
                this.logUtil.put(this.commonStrings.FAILURE, this, "setShippingAddress", e);
            }
        }
        }
    

        public virtual String getUserName()
        {
        return this.userName;
        }
    

        public String createTableStatement()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.CREATE_TABLE).append_(this.getTableName()).append_(this.sqlStrings.START).append_(StreetAddressData.ID).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL).append_(UserData.USERNAME).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(StreetAddressData.DEFAULT).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(StreetAddressData.NAME).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(StreetAddressData.STREET).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_(StreetAddressData.CITY).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_(StreetAddressData.STATE).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_(StreetAddressData.CODE).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_(StreetAddressData.COUNTRY).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_(EntryData.getInstance().TIMECREATED).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(this.sqlStrings.PRIMARY_KEY).append_(StreetAddressData.ID).append_(this.sqlStrings.END);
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
    

        public override String dropTable()
        {
        return base.dropTable();
        }
    }
}

