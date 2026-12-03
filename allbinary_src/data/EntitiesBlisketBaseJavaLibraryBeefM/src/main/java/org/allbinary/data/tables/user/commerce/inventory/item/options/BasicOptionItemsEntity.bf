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

    public class BasicOptionItemsEntity : AbSqlBean, BasicOptionItemsEntityInterface
    {
        public LogUtil logUtil;
        public BasicItemData basicItemData;
        public String tableName;

        public void jfields_BasicOptionItemsEntity()
        {
            this.logUtil = LogUtil.getInstance();
            this.basicItemData = BasicItemData.getInstance();
            this.tableName = "basicoptionitems";
        }
    

        public this() : base(new InventoryDbInitInfo())
        {
            this.jfields_BasicOptionItemsEntity();
        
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
        stringBuffer.append_(this.sqlStrings.CREATE_TABLE).append_(this.tableName).append_(this.sqlStrings.START).append_(this.basicItemData.ID).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_(BasicOptionItemData.OPTION_ONE_TITLE).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(BasicOptionItemData.DEFAULT_OPTION_ITEM).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(BasicOptionItemData.DEFAULT_OPTION_VALUE).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(BasicOptionItemData.OPTION_ONE_ONE_ITEM).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(BasicOptionItemData.OPTION_ONE_ONE_VALUE).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(BasicOptionItemData.OPTION_ONE_TWO_ITEM).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(BasicOptionItemData.OPTION_ONE_TWO_VALUE).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(BasicOptionItemData.OPTION_ONE_THREE_ITEM).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(BasicOptionItemData.OPTION_ONE_THREE_VALUE).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(BasicOptionItemData.OPTION_ONE_FOUR_ITEM).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(BasicOptionItemData.OPTION_ONE_FOUR_VALUE).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(BasicOptionItemData.OPTION_ONE_FIVE_ITEM).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(BasicOptionItemData.OPTION_ONE_FIVE_VALUE).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(BasicOptionItemData.OPTION_ONE_SIX_ITEM).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(BasicOptionItemData.OPTION_ONE_SIX_VALUE).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(BasicOptionItemData.OPTION_ONE_SEVEN_ITEM).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(BasicOptionItemData.OPTION_ONE_SEVEN_VALUE).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(BasicOptionItemData.OPTION_ONE_EIGHT_ITEM).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(BasicOptionItemData.OPTION_ONE_EIGHT_VALUE).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(BasicOptionItemData.OPTION_ONE_NINE_ITEM).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(BasicOptionItemData.OPTION_ONE_NINE_VALUE).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(EntryData.getInstance().TIMECREATED).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(EntryData.getInstance().LASTMODIFIED).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(this.sqlStrings.PRIMARY_KEY).append_(this.basicItemData.ID).append_(this.sqlStrings.END);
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

