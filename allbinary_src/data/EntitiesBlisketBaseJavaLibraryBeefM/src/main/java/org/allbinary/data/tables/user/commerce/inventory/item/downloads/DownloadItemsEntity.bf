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

    public class DownloadItemsEntity : AbSqlBean, DownloadItemsEntityInterface
    {
        public LogUtil logUtil;
        public BasicItemData basicItemData;
        public String tableName;

        public void jfields_DownloadItemsEntity()
        {
            this.logUtil = LogUtil.getInstance();
            this.basicItemData = BasicItemData.getInstance();
            this.tableName = "downloaditems";
        }
    

        public this() : base(new InventoryDbInitInfo())
        {
            this.jfields_DownloadItemsEntity();
        
        this.setTableName(this.tableName);
        }
    

        public override void insert(BasicArrayList values)
        {
        {
            base.insert(values);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, this.INSERT);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.INSERT, e);
            }
        }
        }
    

        public virtual void delete_(String value)
        {
        {
            base.deleteWhere(DownloadItemData.ID, value);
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
    

        public virtual void update(HashMap updatedValues)
        {
        base.updateWhere(DownloadItemData.ID, ((String)(Object)(updatedValues.get(DownloadItemData.ID))), updatedValues);
        }
    

        public virtual BasicArrayList getForItem(String id)
        {
        BasicArrayList returnVector = new BasicArrayListD();
        HashMap keysAndValues = StdUtil.getInstance().createHashMap();
        keysAndValues.put(this.basicItemData.ID, id);
        BasicArrayList vector = base.getRows(keysAndValues);
        int32 size = vector.size();
        for (int32 index = 0; index < size; index++)
        {
            HashMap hashMap = ((HashMap)(Object)(vector.get(index)));
            returnVector.add(new DownloadableItem(hashMap));
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
        {
            this.logUtil.putF(JR.cat("Found: ", JR.str(size)), this, "getForItem");
        }
        return returnVector;
        }
    

        public virtual BasicArrayList getForItem(String id, String downloadItemId)
        {
        BasicArrayList returnVector = new BasicArrayListD();
        HashMap keysAndValues = StdUtil.getInstance().createHashMap();
        keysAndValues.put(this.basicItemData.ID, id);
        keysAndValues.put(DownloadItemData.ID, downloadItemId);
        BasicArrayList vector = base.getRows(keysAndValues);
        int32 size = vector.size();
        for (int32 index = 0; index < size; index++)
        {
            HashMap hashMap = ((HashMap)(Object)(vector.get(index)));
            returnVector.add(new DownloadableItem(hashMap));
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
        {
            this.logUtil.putF(JR.cat("Found: ", JR.str(size)), this, "getForItem");
        }
        return returnVector;
        }
    

        public String createTableStatement()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.CREATE_TABLE).append_(this.tableName).append_(this.sqlStrings.START).append_(DownloadItemData.ID).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(this.basicItemData.ID).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(EntryData.getInstance().ENABLE).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(DownloadItemData.SPECIAL_NAME).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(DownloadItemData.VERSION).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(DownloadItemData.CHANGES).append_(this.sqlTypeStrings.BLOB_NOT_NULL).append_(DownloadItemData.SYSTEM).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(DownloadItemData.PLATFORM).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(DownloadItemData.LICENSE_FILE).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(DownloadItemData.FILE).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(DownloadItemData.SIZE).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(DownloadItemData.VALID_TIME).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(DownloadItemData.RETRIES).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(EntryData.getInstance().TIMECREATED).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(EntryData.getInstance().LASTMODIFIED).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(this.sqlStrings.PRIMARY_KEY).append_(DownloadItemData.ID).append_(this.sqlStrings.END);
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

