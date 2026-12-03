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

    public class BasicGroupItemsEntity : AbSqlBean, BasicGroupItemsEntityInterface
    {
        public LogUtil logUtil;
        public BasicItemData basicItemData;
        public String tableName;

        public void jfields_BasicGroupItemsEntity()
        {
            this.logUtil = LogUtil.getInstance();
            this.basicItemData = BasicItemData.getInstance();
            this.tableName = "basicgroupeditems";
        }
    

        public this() : base(new InventoryDbInitInfo())
        {
            this.jfields_BasicGroupItemsEntity();
        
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
    

        public String createTableStatement()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.CREATE_TABLE).append_(this.tableName).append_(this.sqlStrings.START).append_(this.basicItemData.ID).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(BasicGroupItemData.ITEM_ONE).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(BasicGroupItemData.ITEM_TWO).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(BasicGroupItemData.ITEM_THREE).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(BasicGroupItemData.ITEM_FOUR).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(BasicGroupItemData.ITEM_FIVE).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(BasicGroupItemData.ITEM_SIX).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(BasicGroupItemData.ITEM_SEVEN).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(BasicGroupItemData.ITEM_EIGHT).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(BasicGroupItemData.ITEM_NINE).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(BasicGroupItemData.ITEM_TEN).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(EntryData.getInstance().TIMECREATED).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(EntryData.getInstance().LASTMODIFIED).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(this.sqlStrings.PRIMARY_KEY).append_(this.basicItemData.ID).append_(this.sqlStrings.END);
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
    }
}

