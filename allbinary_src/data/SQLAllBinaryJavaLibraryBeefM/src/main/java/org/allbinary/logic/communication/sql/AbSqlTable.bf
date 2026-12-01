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

    public class AbSqlTable : AbSqlBasic
    {
        public LogUtil logUtil;
        public String tableName;
        public String METHOD_CREATED_TABLE;
        public String METHOD_DROP_TABLE;
        public String TABLE_CREATION_SUCCESS;
        public String DROPPED_SUCCESS;

        public void jfields_AbSqlTable()
        {
            this.logUtil = LogUtil.getInstance();
            this.METHOD_CREATED_TABLE = "createTable()";
            this.METHOD_DROP_TABLE = "dropTable()";
            this.TABLE_CREATION_SUCCESS = "Table Creation Successful: ";
            this.DROPPED_SUCCESS = " Dropped Successfully";
        }
    

        public this(DbConnectionInfo databaseConnectionInfoInterface) : base(databaseConnectionInfoInterface)
        {
            this.jfields_AbSqlTable();
        
        }
    

        public virtual void setTableName(String tableName)
        {
        this.tableName = tableName;
        }
    

        public virtual String getTableName()
        {
        return this.tableName;
        }
    

        public virtual String createTable(String data)
        {
        {
            this.executeSQLStatement(data);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.putF(JR.cat(JR.cat(JR.cat(JR.str(this.TABLE_CREATION_SUCCESS), JR.str(this.tableName)), " with statement: "), JR.str(data)), this, this.METHOD_CREATED_TABLE);
            }
            return JR.cat(JR.str(this.tableName), JR.str(this.sqlStrings.CREATE_RETURN));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                this.logUtil.put(JR.cat(JR.cat(JR.cat("Table Creation Failed: ", JR.str(this.tableName)), " with statement: "), JR.str(data)), this, this.METHOD_CREATED_TABLE, e);
            }
            return JR.cat(JR.cat("Failed to Create ", JR.str(this.tableName)), " table.");
        }
        }
    

        public virtual String dropTable()
        {
        String sqlStatement = JR.cat(JR.str(this.sqlStrings.DROP_TABLE), JR.str(this.tableName));
        {
            this.executeSQLStatement(sqlStatement);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.putF(JR.cat(JR.str(this.SUCCESS_SQL_STATEMENT), JR.str(sqlStatement)), this, this.METHOD_DROP_TABLE);
            }
            return JR.cat(JR.str(this.tableName), JR.str(this.DROPPED_SUCCESS));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                this.logUtil.put(JR.cat(JR.str(this.FAILED_SQL_STATEMENT), JR.str(sqlStatement)), this, this.METHOD_DROP_TABLE, e);
            }
            return JR.cat(JR.cat("Failed to Drop ", JR.str(this.tableName)), " table.");
        }
        }
    }
}

