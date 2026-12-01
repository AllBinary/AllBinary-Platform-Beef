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

    public class LogTableEntity : AbSqlBean, LogTableEntityInterface
    {
        public String tableName;

        public void jfields_LogTableEntity()
        {
            this.tableName = "log";
        }
    

        public this() : base(new LogDbInitInfo())
        {
            this.jfields_LogTableEntity();
        
        this.setTableName(this.tableName);
        }
    

        public String createTableStatement()
        {
        AbeHttpRequestInfoData abeHttpRequestInfoData = AbeHttpRequestInfoData.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.CREATE_TABLE).append_(this.tableName).append_(this.sqlStrings.START).append_(this.sqlStrings.ID).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(abeHttpRequestInfoData.HTTP_USER_AGENT).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(abeHttpRequestInfoData.REMOTE_HOST).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_(abeHttpRequestInfoData.REMOTE_ADDRESS).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(abeHttpRequestInfoData.REQUEST_FILE_PATH).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(abeHttpRequestInfoData.REMOTE_PORT).append_(this.sqlTypeStrings.MAX_INT_UNSIGNED_NOT_NULL).append_(EntryData.getInstance().TIMECREATED).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(this.sqlStrings.PRIMARY_KEY).append_(this.sqlStrings.ID).append_(this.sqlStrings.END);
        return JR.toString(stringBuffer);
        }
    

        public virtual String createTable()
        {
        return base.createTable(this.createTableStatement());
        }
    

        public override void deleteWhere(String key, String value)
        {
        base.deleteWhere(key, value);
        }
    

        public override void insert(BasicArrayList values)
        {
        base.insert(values);
        }
    

        public override String dropTable()
        {
        return base.dropTable();
        }
    }
}

