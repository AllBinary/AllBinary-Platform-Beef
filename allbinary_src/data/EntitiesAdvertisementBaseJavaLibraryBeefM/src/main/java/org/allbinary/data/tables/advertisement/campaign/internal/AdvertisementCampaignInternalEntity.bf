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

    public class AdvertisementCampaignInternalEntity : AbSqlBean, AdvertisementCampaignInternalEntityInterface
    {
        public LogUtil logUtil;
        public String tableName;

        public void jfields_AdvertisementCampaignInternalEntity()
        {
            this.logUtil = LogUtil.getInstance();
            this.tableName = "adCampaignInternal";
        }
    

        public this() : base(new UserDbInitInfo())
        {
            this.jfields_AdvertisementCampaignInternalEntity();
        
        this.setTableName(this.tableName);
        }
    

        public virtual void delete_(String value)
        {
        {
            base.deleteWhere(StoreFrontData.getInstance().NAME, value);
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
    

        public virtual AdvertisementCampaignsInterface getCampaignsInStore(String storeName)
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
                vector.add(((AdvertisementCampaignInterface)(Object)(new AdvertisementCampaign(hashMap))));
            }
        }
        return ((AdvertisementCampaignsInterface)(Object)(new AdvertisementCampaigns(vector)));
        }
    

        public virtual AdvertisementCampaignInterface get(String storeName, String name)
        {
        HashMap keysAndValues = StdUtil.getInstance().createHashMap();
        keysAndValues.put(StoreFrontData.getInstance().NAME, storeName);
        keysAndValues.put(AdvertisementCampaignData.getInstance().NAME, name);
        HashMap hashMap = base.getRow(keysAndValues);
        if (hashMap != null)
        {
            return ((AdvertisementCampaignInterface)(Object)(new AdvertisementCampaign(hashMap)));
        }
        else
        {
            return null;
        }
        }
    

        public virtual void update(HashMap updatedValues)
        {
        base.updateWhere(EntryData.getInstance().ID, ((String)(Object)(updatedValues.get(EntryData.getInstance().ID))), updatedValues);
        }
    

        public String createTableStatement()
        {
        EntryData entryData = EntryData.getInstance();
        AdvertisementCampaignData advertisementCampaignData = AdvertisementCampaignData.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append_(this.getTableName());
        stringBuffer.append_(this.sqlStrings.START);
        stringBuffer.append_(entryData.ID).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(StoreFrontData.getInstance().NAME).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(advertisementCampaignData.NAME).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(advertisementCampaignData.DESCRIPTION).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(advertisementCampaignData.CONFIG).append_(this.sqlTypeStrings.BLOB_NOT_NULL).append_(TimeData.getInstance().START).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(TimeData.getInstance().END).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(entryData.TIMECREATED).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(entryData.LASTMODIFIED).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(this.sqlStrings.PRIMARY_KEY).append_(entryData.ID).append_(this.sqlStrings.END);
        return JR.toString(stringBuffer);
        }
    

        public virtual String createTable()
        {
        String returnStr = base.createTable(this.createTableStatement());
        return returnStr;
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

