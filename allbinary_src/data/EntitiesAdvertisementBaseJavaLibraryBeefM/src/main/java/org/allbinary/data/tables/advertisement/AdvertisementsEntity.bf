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

    public class AdvertisementsEntity : AbSqlBean, AdvertisementsEntityInterface
    {
        public LogUtil logUtil;
        public String tableName;
        public String _INDEX;

        public void jfields_AdvertisementsEntity()
        {
            this.logUtil = LogUtil.getInstance();
            this.tableName = "advertisements";
            this._INDEX = "_index";
        }
    

        public this() : base(new UserDbInitInfo())
        {
            this.jfields_AdvertisementsEntity();
        
        this.setTableName(this.tableName);
        }
    

        public virtual void delete_(String value)
        {
        {
            base.deleteWhere(EntryData.getInstance().ID, value);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete_);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.commonStrings.delete_, e);
            }
        }
        }
    

        public virtual BasicArrayList get(String storeName)
        {
        HashMap keysAndValues = StdUtil.getInstance().createHashMap();
        keysAndValues.put(StoreFrontData.getInstance().NAME, storeName);
        BasicArrayList hashMapVector = base.getRows(keysAndValues);
        BasicArrayList vector = new BasicArrayListD();
        int32 size = hashMapVector.size();
        for (int32 index = 0; index < size; index++)
        {
            HashMap hashMap = ((HashMap)(Object)(hashMapVector.get(index)));
        }
        return vector;
        }
    

        public virtual AdvertisementInterface get(String storeName, String advertismentName)
        {
        HashMap keysAndValues = StdUtil.getInstance().createHashMap();
        keysAndValues.put(StoreFrontData.getInstance().NAME, storeName);
        keysAndValues.put(AdvertisementData.getInstance().NAME, advertismentName);
        HashMap hashMap = base.getRow(keysAndValues);
        return null;
        }
    

        public String createTableStatement()
        {
        AdvertisementData advertisementData = AdvertisementData.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append_(this.getTableName()).append_(this.sqlStrings.START).append_(advertisementData.NAME).append_(this._INDEX).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(advertisementData.NAME).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(StoreFrontData.getInstance().NAME).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(advertisementData.DESCRIPTION).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(DynamicObjectData.NAME).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(EntryData.getInstance().TIMECREATED).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(EntryData.getInstance().LASTMODIFIED).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(this.sqlStrings.PRIMARY_KEY).append_(advertisementData.NAME).append_(this.sqlStrings.END);
        return JR.toString(stringBuffer);
        }
    

        public virtual String createTable()
        {
        String returnStr = base.createTable(this.createTableStatement());
        return returnStr;
        }
    

        public virtual void update(HashMap updatedValues)
        {
        base.updateWhere(EntryData.getInstance().ID, ((String)(Object)(updatedValues.get(EntryData.getInstance().ID))), updatedValues);
        }
    

        public override String dropTable()
        {
        return base.dropTable();
        }
    

        public override void insert(BasicArrayList values)
        {
        base.insert(values);
        }
    }
}

