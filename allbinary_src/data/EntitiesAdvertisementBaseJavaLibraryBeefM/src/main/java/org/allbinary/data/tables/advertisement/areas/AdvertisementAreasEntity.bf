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

    public class AdvertisementAreasEntity : AbSqlBean, AdvertisementAreasEntityInterface
    {
        public LogUtil logUtil;
        public String tableName;

        public void jfields_AdvertisementAreasEntity()
        {
            this.logUtil = LogUtil.getInstance();
            this.tableName = "advertisements";
        }
    

        public this() : base(new UserDbInitInfo())
        {
            this.jfields_AdvertisementAreasEntity();
        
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
            if (hashMap != null)
            {
                vector.add(((AdvertisementAreaInterface)(Object)(new AdvertisementArea(hashMap))));
            }
        }
        return vector;
        }
    

        public virtual AdvertisementAreaInterface get(String storeName, String advertisementAreaName)
        {
        HashMap keysAndValues = StdUtil.getInstance().createHashMap();
        keysAndValues.put(StoreFrontData.getInstance().NAME, storeName);
        keysAndValues.put(AdvertisementAreaData.getInstance().NAME, advertisementAreaName);
        HashMap hashMap = base.getRow(keysAndValues);
        if (hashMap != null)
        {
            return ((AdvertisementAreaInterface)(Object)(new AdvertisementArea(hashMap)));
        }
        else
        {
            return null;
        }
        }
    

        public String createTableStatement()
        {
        AdvertisementAreaData advertisementAreaData = AdvertisementAreaData.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append_(this.getTableName());
        stringBuffer.append_(this.sqlStrings.START);
        stringBuffer.append_(advertisementAreaData.NAME).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(StoreFrontData.getInstance().NAME).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(advertisementAreaData.DESCRIPTION).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(advertisementAreaData.CONSTRAINTS).append_(this.sqlTypeStrings.BLOB_NOT_NULL).append_(AdvertisementCampaignData.getInstance().NAME).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(EntryData.getInstance().TIMECREATED).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(EntryData.getInstance().LASTMODIFIED).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(this.sqlStrings.PRIMARY_KEY).append_(advertisementAreaData.NAME).append_(this.sqlStrings.END);
        return JR.toString(stringBuffer);
        }
    

        public virtual String createTable()
        {
        String returnStr = base.createTable(this.createTableStatement());
        return returnStr;
        }
    

        public virtual void update(HashMap updatedValues)
        {
        base.updateWhere(AdvertisementAreaData.getInstance().NAME, ((String)(Object)(updatedValues.get(AdvertisementAreaData.getInstance().NAME))), updatedValues);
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

