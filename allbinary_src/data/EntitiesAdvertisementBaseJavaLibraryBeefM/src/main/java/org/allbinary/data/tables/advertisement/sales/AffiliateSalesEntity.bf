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

    public class AffiliateSalesEntity : AbSqlBean, AffiliateSalesEntityInterface
    {
        public LogUtil logUtil;
        public String tableName;

        public void jfields_AffiliateSalesEntity()
        {
            this.logUtil = LogUtil.getInstance();
            this.tableName = "affiliate";
        }
    

        public this() : base(new UserDbInitInfo())
        {
            this.jfields_AffiliateSalesEntity();
        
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
    

        public String createTableStatement()
        {
        EntryData entryData = EntryData.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append_(this.getTableName());
        stringBuffer.append_(this.sqlStrings.START);
        stringBuffer.append_(entryData.ID).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(StoreFrontData.getInstance().NAME).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(GroupData.NAME).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(DynamicObjectData.NAME).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(entryData.TIMECREATED).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(entryData.LASTMODIFIED).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(this.sqlStrings.PRIMARY_KEY).append_(entryData.ID).append_(this.sqlStrings.END);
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

