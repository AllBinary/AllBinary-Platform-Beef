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

    public class QuoteRequestEntity : AbSqlBean, QuoteRequestEntityInterface
    {
        public LogUtil logUtil;
        public String tableName;

        public void jfields_QuoteRequestEntity()
        {
            this.logUtil = LogUtil.getInstance();
            this.tableName = "quoterequest";
        }
    

        public this() : base(new UserDbInitInfo())
        {
            this.jfields_QuoteRequestEntity();
        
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
    

        public virtual QuoteRequest get(String userName, int32 id)
        {
        HashMap row = StdUtil.getInstance().createHashMap();
        row.put(UserData.USERNAME, userName);
        row.put(QuoteRequestData.getInstance().ID, JInteger.toString(id));
        HashMap quoteRequestHashMap = base.getRow(row);
        if (quoteRequestHashMap != null)
        {
            return new QuoteRequest(quoteRequestHashMap);
        }
        else
        {
            return null;
        }
        }
    

        public virtual BasicArrayList getIds(String userName)
        {
        return base.getColumnWhere(QuoteRequestData.getInstance().ID, UserData.USERNAME, userName);
        }
    

        public override void deleteWhere(String key, String value)
        {
        {
            base.deleteWhere(key, value);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, "deleteWhere");
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, "deleteWhere", e);
            }
        }
        }
    

        public String createTableStatement()
        {
        QuoteRequestData quoteRequestData = QuoteRequestData.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.CREATE_TABLE).append_(this.tableName).append_(this.sqlStrings.START);
        stringBuffer.append_(quoteRequestData.ID).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_(UserData.USERNAME);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(quoteRequestData.PROJECT_INFO);
        stringBuffer.append_(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_(quoteRequestData.CUSTOMER_COMMENTS);
        stringBuffer.append_(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_(quoteRequestData.BUDGET);
        stringBuffer.append_(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_(quoteRequestData.TIMEFRAME);
        stringBuffer.append_(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_(quoteRequestData.COMMENTS);
        stringBuffer.append_(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_(EntryData.getInstance().TIMECREATED);
        stringBuffer.append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_(EntryData.getInstance().LASTMODIFIED);
        stringBuffer.append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_(this.sqlStrings.PRIMARY_KEY);
        stringBuffer.append_(quoteRequestData.ID);
        stringBuffer.append_(this.sqlStrings.END);
        return JR.toString(stringBuffer);
        }
    

        public virtual String createTable()
        {
        return base.createTable(this.createTableStatement());
        }
    

        public override String dropTable()
        {
        String result = JString.newString(base.dropTable());
        return result;
        }
    

        public virtual void update(String userName, HashMap updatedValues)
        {
        base.updateWhere(UserData.USERNAME, userName, updatedValues);
        }
    }
}

