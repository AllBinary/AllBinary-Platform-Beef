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

    public class InitSql
    {
        public StringUtil stringUtil;
        public CommonSeps commonSeps;
        public SqlTypeStrings sqlTypeStrings;
        public SqlStrings sqlStrings;
        public StdUtil stdUtil;
        public String INSERT;
        public String UPDATE;
        public DbConnectionInfo databaseConnectionInfoInterface;
        public String userid;
        public String password;
        public String tableName;
        public Connection conn;
        public bool useridAndPassword;
        public String SUCCESS_SQL_STATEMENT;
        public String FAILED_SQL_STATEMENT;
        public String INIT_SQL;
        public CommonStrings commonStrings;
        public String EQUAL_QUOTE;
        public String METHOD_GET_ROW;
        public String METHOD_UPDATE_WHERE;
        public String ROW_VALUE_LABEL;
        public String NO_RESULTS_IN_RESULT_SET;
        public String INSERT_END;

        public void jfields_InitSql()
        {
            this.stringUtil = StringUtil.getInstance();
            this.commonSeps = CommonSeps.getInstance();
            this.sqlTypeStrings = SqlTypeStrings.getInstance();
            this.sqlStrings = SqlStrings.getInstance();
            this.stdUtil = StdUtil.getInstance();
            this.INSERT = "insert";
            this.UPDATE = "update";
            this.SUCCESS_SQL_STATEMENT = "Success\nSQL Statement: ";
            this.FAILED_SQL_STATEMENT = "Failed\nSQL Statement: ";
            this.INIT_SQL = "InitSql";
            this.commonStrings = CommonStrings.getInstance();
            this.EQUAL_QUOTE = "=\"";
            this.METHOD_GET_ROW = "getRow()";
            this.METHOD_UPDATE_WHERE = "updateWhere()";
            this.ROW_VALUE_LABEL = "Row Value: ";
            this.NO_RESULTS_IN_RESULT_SET = "No Results in ResultSet";
            this.INSERT_END = "')";
        }
    

        public this(DbConnectionInfo databaseConnectionInfoInterface)
        {
            this.jfields_InitSql();
        this.setDatabaseConnectionInfoInterface(databaseConnectionInfoInterface);
        }
    

        public virtual void setTable(String tableName)
        {
        this.tableName = tableName;
        }
    

        public virtual void setDatabaseConnectionInfoInterface(DbConnectionInfo databaseConnectionInfoInterface)
        {
        this.databaseConnectionInfoInterface = databaseConnectionInfoInterface;
        }
    

        public virtual bool createTable(String tableData)
        {
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("Creating Table: ");
            stringBuffer.append_(tableData);
            PreLogUtil.put(JR.toString(stringBuffer), this.INIT_SQL, "createTable()");
            this.executeSQLStatement(tableData);
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                PreLogUtil.putOE(this.commonStrings.EXCEPTION, this.INIT_SQL, "createTable()", e);
            }
            return false;
        }
        }
    

        public virtual bool dropTable()
        {
        String sqlStatement = JR.cat(JR.str(this.sqlStrings.DROP_TABLE), JR.str(this.tableName));
        {
            this.executeSQLStatement(sqlStatement);
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                PreLogUtil.putOE(this.commonStrings.EXCEPTION, this.INIT_SQL, "dropTables()", e);
            }
            return false;
        }
        }
    

        public virtual HashMap getRow(HashMap keysAndValues)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.SELECT_ALL_FROM);
        stringBuffer.append_(this.tableName);
        stringBuffer.append_(this.sqlStrings.WHERE);
        {
            HashMap result = null;
            Set set = keysAndValues.keySet();
            Object[] keyArray = set.toArray();
            int32 size = ((int32)keyArray.Count);
            for (int32 i = 0; i < size; i++)
            {
                String key = ((String)(Object)(keyArray[i]));
                String value = JString.newString(((String)(Object)(keysAndValues.get(key))));
                stringBuffer.append_(key);
                stringBuffer.append_(this.sqlStrings.EQUAL_QUOTE);
                stringBuffer.append_(this.getValue(value));
                stringBuffer.append_(this.sqlStrings.CLOSE_QUOTE);
                if (i < (size - 1))
                {
                    stringBuffer.append_(this.sqlStrings.AND);
                }
            }
            String sqlStatement = JR.toString(stringBuffer);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                PreLogUtil.put(JR.cat(JR.str(this.sqlStrings.SQL_STATEMENT_LABEL), JR.str(sqlStatement)), this.INIT_SQL, this.METHOD_GET_ROW);
            }
            ResultSet rset = this.executeSQLStatement(sqlStatement);
            ResultSetMetaData resultSetMetaData = rset.getMetaData();
            while (rset.next())
            {
                result = this.stdUtil.createHashMap();
                int32 columnCount = resultSetMetaData.getColumnCount();
                for (int32 index = 1; index <= columnCount; index++)
                {
                    String columnName = resultSetMetaData.getColumnName(index);
                    String field = rset.getString(columnName);
                    result.put(columnName, field);
                }
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
                {
                    PreLogUtil.put(JR.cat(JR.str(this.ROW_VALUE_LABEL), JR.str(JR.toString(result))), this.INIT_SQL, this.METHOD_GET_ROW);
                }
                return result;
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                PreLogUtil.put(this.NO_RESULTS_IN_RESULT_SET, this.INIT_SQL, this.METHOD_GET_ROW);
            }
            return null;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                PreLogUtil.putOE(JR.cat(JR.str(this.FAILED_SQL_STATEMENT), JR.str(stringBuffer)), this.INIT_SQL, this.METHOD_GET_ROW, e);
            }
            return null;
        }
        }
    

        public virtual void updateWhere(String key, String value, HashMap updatedKeyValuePairs)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.UPDATE);
        stringBuffer.append_(this.tableName);
        stringBuffer.append_(this.sqlStrings.SET);
        {
            Object[] columnArray = updatedKeyValuePairs.keySet().toArray();
            int32 size = ((int32)columnArray.Count);
            for (int32 i = 0; i < size; i++)
            {
                String columnName = JR.toString(columnArray[i]);
                stringBuffer.append_(this.commonSeps.SPACE);
                stringBuffer.append_(columnName);
                stringBuffer.append_(this.EQUAL_QUOTE);
                String columnValue = ((String)(Object)(updatedKeyValuePairs.get(columnName)));
                if (columnValue == null)
                {
                    columnValue = this.stringUtil.EMPTY_STRING;
                }
                else
                {
                }
                stringBuffer.append_(this.getValue(columnValue));
                stringBuffer.append_(this.sqlStrings.CLOSE_QUOTE);
                if (i < (size - 1))
                {
                    stringBuffer.append_(this.commonSeps.COMMA);
                }
            }
            stringBuffer.append_(this.sqlStrings.WHERE);
            stringBuffer.append_(key);
            stringBuffer.append_(this.sqlStrings.EQUAL_QUOTE);
            stringBuffer.append_(this.getValue(value));
            stringBuffer.append_(this.sqlStrings.CLOSE_QUOTE);
            String sqlStatement = JR.toString(stringBuffer);
            this.executeSQLStatement(sqlStatement);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                PreLogUtil.put(JR.cat(JR.str(this.SUCCESS_SQL_STATEMENT), JR.str(sqlStatement)), this.INIT_SQL, this.METHOD_UPDATE_WHERE);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                PreLogUtil.putOE(JR.cat(JR.str(this.FAILED_SQL_STATEMENT), JR.str(stringBuffer)), this.INIT_SQL, this.METHOD_UPDATE_WHERE, e);
            }
        }
        }
    

        public virtual void insert(BasicArrayList values)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.INSERT_INTO);
        stringBuffer.append_(this.tableName);
        stringBuffer.append_(this.sqlStrings.VALUES);
        {
            int32 size = values.size();
            for (int32 i = 0; i < (size - 1); i++)
            {
                String value = this.getValue(((String)(Object)(values.get(i))));
                stringBuffer.append_(value);
                stringBuffer.append_(this.sqlStrings.SINGLE_QUOTE_COMMA_SEP);
            }
            String value = this.getValue(((String)(Object)(values.get(values.size() - 1))));
            stringBuffer.append_(value);
            stringBuffer.append_(this.INSERT_END);
            String sqlStatement = JR.toString(stringBuffer);
            this.executeSQLStatement(sqlStatement);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                PreLogUtil.put(JR.cat(JR.str(this.SUCCESS_SQL_STATEMENT), JR.str(sqlStatement)), this.INIT_SQL, this.INSERT);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                PreLogUtil.putOE(JR.cat(JR.str(this.FAILED_SQL_STATEMENT), JR.str(JR.toString(stringBuffer))), this.INIT_SQL, this.INSERT, e);
            }
        }
        }
    

        public String getValue(String value)
        {
        if (StringValidationUtil.getInstance().isEmpty(value))
        {
            return this.stringUtil.EMPTY_STRING;
        }
        else
        {
            return value;
        }
        }
    

        public virtual ResultSet executeSQLStatement(String statement)
        {
        {
            if (this.conn == null)
            {
                this.initialize();
            }
            Statement stmt = this.conn.createStatement();
            stmt.execute(statement);
            ResultSet rset = stmt.getResultSet();
            stmt.close();
            return rset;
        }
        if (JR.jcatching)
        {
            SQLException e = (SQLException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                PreLogUtil.putOE(this.commonStrings.EXCEPTION, this.INIT_SQL, "executeSQLStatement()", e);
            }
            { JR.Throw(e); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                PreLogUtil.putOE(this.commonStrings.EXCEPTION, this.INIT_SQL, "executeSQLStatement()", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    

        public void createConnection()
        {
        {
            if (this.useridAndPassword == true)
            {
                this.conn = DriverManager.getConnection(this.databaseConnectionInfoInterface.getUrl(), this.userid, this.password);
            }
            else
            {
                this.conn = DriverManager.getConnection(this.databaseConnectionInfoInterface.getUrl());
            }
        }
        if (JR.jcatching)
        {
            SQLException se = (SQLException)(JR.jcaught);
            PreLogUtil.putOE(this.commonStrings.EXCEPTION, this.INIT_SQL, "createConnection()", se);
            { JR.Throw(se); return; }
        }
        }
    

        public void initialize()
        {
        {
            {
                String jdbcDriver = this.databaseConnectionInfoInterface.getJdbcDriver();
                PreLogUtil.put(JR.toString(new StringMaker().append_("Loading DbConnnectionInfo: ").append_(JR.getClass(this.databaseConnectionInfoInterface)).append_(" Driver: ").append_(jdbcDriver)), this.INIT_SQL, "initialize()");
                String.forName(jdbcDriver).newInstance();
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
                {
                    PreLogUtil.putOE(JR.cat("LoadDriver Failed: ", JR.str(this.databaseConnectionInfoInterface.getJdbcDriver())), this.INIT_SQL, "initialize()", e);
                }
                { JR.Throw(e); return; }
            }
            if ((this.userid == null) && (this.password == null))
            {
                this.useridAndPassword = true;
            }
            this.createConnection();
        }
        if (JR.jcatching)
        {
            JException se = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                PreLogUtil.putOE(this.commonStrings.EXCEPTION, this.INIT_SQL, "initialize()", se);
            }
            { JR.Throw(se); return; }
        }
        }
    

        public virtual DatabaseConnectionInfoInterface getDatabaseConnectionInfoInterface()
        {
        return this.databaseConnectionInfoInterface;
        }
    }
}

