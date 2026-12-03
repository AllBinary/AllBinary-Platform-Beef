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

    public class InventoryEntity : AbSqlBean, InventoryEntityInterface
    {
        public LogUtil logUtil;
        public BasicItemData basicItemData;
        public String tableName;

        public void jfields_InventoryEntity()
        {
            this.logUtil = LogUtil.getInstance();
            this.basicItemData = BasicItemData.getInstance();
            this.tableName = "basicinventory";
        }
    

        public this() : base(new InventoryDbInitInfo())
        {
            this.jfields_InventoryEntity();
        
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
            base.deleteWhere(this.basicItemData.ID, value);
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
    

        public virtual BasicArrayList getItems(StoreFrontInterface storeFrontInterface)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
        {
            this.logUtil.putF(JR.cat("Getting Items For: ", JR.str(storeFrontInterface.getName())), this, "getItems");
        }
        BasicArrayList itemVector = new BasicArrayListD();
        HashMap keysAndValues = StdUtil.getInstance().createHashMap();
        BasicArrayList itemHashMapVector = base.getRows(keysAndValues);
        int32 size = itemHashMapVector.size();
        for (int32 i = 0; i < size; i++)
        {
            HashMap itemHashMap = ((HashMap)(Object)(itemHashMapVector.get(i)));
            if (itemHashMap != null)
            {
                String category = ((String)(Object)(itemHashMap.get(this.basicItemData.CATEGORY)));
                if ((!(StringValidationUtil.getInstance().isEmpty(category))) && JString.startsWith(category, storeFrontInterface.getCategoryPath()))
                {
                    itemVector.add(new BasicItem(itemHashMap));
                }
            }
        }
        return itemVector;
        }
    

        public virtual ItemInterface getItem(String id)
        {
        HashMap keysAndValues = StdUtil.getInstance().createHashMap();
        keysAndValues.put(this.basicItemData.ID, id);
        HashMap itemHashMap = base.getRow(keysAndValues);
        if (itemHashMap != null)
        {
            return new BasicItem(itemHashMap);
        }
        else
        {
            return null;
        }
        }
    

        public virtual String getWeight(String id)
        {
        return base.getField(this.basicItemData.ID, id, this.basicItemData.WEIGHT);
        }
    

        public String createTableStatement()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append_(this.tableName);
        stringBuffer.append_(this.sqlStrings.START);
        stringBuffer.append_(this.basicItemData.ID);
        stringBuffer.append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_(this.basicItemData.NUMBER);
        stringBuffer.append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_(this.basicItemData.INBASKETS);
        stringBuffer.append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_(this.basicItemData.WEIGHT);
        stringBuffer.append_(" VARCHAR(20) NOT NULL,");
        stringBuffer.append_(EntryData.getInstance().ENABLE);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.NEWORUSED);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.SUMMARY);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.DISTRIBUTOR);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.IDUSEDBYDISTRIBUTOR);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.PRODUCEDBY);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.PRODUCTIONDATE);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.STARTPRODUCTIONDATE);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.DESCRIPTION);
        stringBuffer.append_(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_(this.basicItemData.KEYWORDS);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.CATEGORY);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.TYPE);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.SMALLIMAGE);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.MEDIUMIMAGE);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.LARGEIMAGE);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(EntryData.getInstance().LASTMODIFIED);
        stringBuffer.append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_(EntryData.getInstance().TIMECREATED);
        stringBuffer.append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_(this.basicItemData.PRICE);
        stringBuffer.append_(" VARCHAR(20) NOT NULL,");
        stringBuffer.append_(this.basicItemData.COMMENT);
        stringBuffer.append_(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_(this.basicItemData.CUSTOMS);
        stringBuffer.append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_(this.basicItemData.DOWNLOADS);
        stringBuffer.append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_(this.basicItemData.GROUPS);
        stringBuffer.append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_(this.basicItemData.OPTIONS);
        stringBuffer.append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_(this.basicItemData.PERMISSIONS);
        stringBuffer.append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_(this.basicItemData.SPECIALS);
        stringBuffer.append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_(this.sqlStrings.PRIMARY_KEY);
        stringBuffer.append_(this.basicItemData.ID);
        stringBuffer.append_(this.sqlStrings.END);
        return JR.toString(stringBuffer);
        }
    

        public virtual String createTable()
        {
        return base.createTable(this.createTableStatement());
        }
    

        public virtual void update(HashMap updatedValues)
        {
        base.updateWhere(this.basicItemData.ID, ((String)(Object)(updatedValues.get(this.basicItemData.ID))), updatedValues);
        }
    

        public override String dropTable()
        {
        return base.dropTable();
        }
    

        public override void deleteWhere(String key, String value)
        {
        base.deleteWhere(key, value);
        }
    }
}

