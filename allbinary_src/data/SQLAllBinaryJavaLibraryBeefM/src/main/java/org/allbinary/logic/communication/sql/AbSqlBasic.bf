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

    public class AbSqlBasic
    {
        public LogUtil logUtil;
        public SqlConnectionPool sqlConnectionPool;
        public DbConnectionInfo databaseConnectionInfoInterface;
        public int32 connectAttemptCounter;
        public Connection conn;
        public StringUtil stringUtil;
        public CommonStrings commonStrings;
        public CommonSeps commonSeps;
        public StdUtil stdUtil;
        public SqlTypeStrings sqlTypeStrings;
        public SqlStrings sqlStrings;
        public String INSERT;
        public String UPDATE;
        public String FAILED_SQL_STATEMENT;
        public String SUCCESS_SQL_STATEMENT;
        public String METHOD_EXECUTED_SQL_STATEMENT;
        public String METHOD_CREATE;
        public String DATABASE_CREATED_LABEL;
        public String DATABASE_CREATION_FAILED_LABEL;
        public String SQL_CONNECTION_FAILED;
        public String SQL_CONNECTION_RETRYING;
        public String SQL_CONNECTION_RETRY;
        public String METHOD_CREATE_CONNECTION;
        public String METHOD_INITIALIZE;
        public String LOAD_JDBC_DRIVER_FAILED_LABEL;

        public void jfields_AbSqlBasic()
        {
            this.logUtil = LogUtil.getInstance();
            this.sqlConnectionPool = SqlConnectionPool.getInstance();
            this.stringUtil = StringUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.commonSeps = CommonSeps.getInstance();
            this.stdUtil = StdUtil.getInstance();
            this.sqlTypeStrings = SqlTypeStrings.getInstance();
            this.sqlStrings = SqlStrings.getInstance();
            this.INSERT = "insert";
            this.UPDATE = "update";
            this.FAILED_SQL_STATEMENT = "Failed\nSQL Statement: ";
            this.SUCCESS_SQL_STATEMENT = "Success\nSQL Statement: ";
            this.METHOD_EXECUTED_SQL_STATEMENT = "executedSQLStatement";
            this.METHOD_CREATE = "create";
            this.DATABASE_CREATED_LABEL = "Database Created: ";
            this.DATABASE_CREATION_FAILED_LABEL = "Database Creation Failed: ";
            this.SQL_CONNECTION_FAILED = "SQL Connection Failed";
            this.SQL_CONNECTION_RETRYING = "SQL Connection Retrying";
            this.SQL_CONNECTION_RETRY = "SQL Connection Retry";
            this.METHOD_CREATE_CONNECTION = "createConnection()";
            this.METHOD_INITIALIZE = "initialize";
            this.LOAD_JDBC_DRIVER_FAILED_LABEL = "Load JDBC Driver Failed: ";
        }
    

        public this(DbConnectionInfo databaseConnectionInfoInterface)
        {
            this.jfields_AbSqlBasic();
        this.databaseConnectionInfoInterface = databaseConnectionInfoInterface;
        this.connectAttemptCounter = 0;
        this.conn = null;
        }
    

        public virtual ResultSet executeSQLStatement(String statement)
        {
        {
            this.initialize();
            Statement stmt = this.conn.createStatement();
            stmt.execute(statement);
            ResultSet rset = stmt.getResultSet();
            stmt.close();
            Connection tempConnection = this.conn;
            this.conn = null;
            this.sqlConnectionPool.add(this.getDatabaseConnectionInfoInterface().getUrl(), tempConnection);
            return rset;
        }
        if (JR.jcatching)
        {
            SQLException e = (SQLException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                this.logUtil.put(JR.cat(JR.str(this.FAILED_SQL_STATEMENT), JR.str(statement)), this, this.METHOD_EXECUTED_SQL_STATEMENT, e);
            }
            this.conn.close();
            this.conn = null;
            { JR.Throw(e); return default; }
        }
        }
    

        public virtual String create(String databaseName)
        {
        {
            this.executeSQLStatement(JR.cat(JR.str(this.sqlStrings.CREATE_DATABASE), JR.str(databaseName)));
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.putF(JR.cat(JR.str(this.DATABASE_CREATED_LABEL), JR.str(databaseName)), this, this.METHOD_CREATE);
            }
            return JR.cat(JR.str(databaseName), JR.str(this.sqlStrings.CREATE_RETURN));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                this.logUtil.put(JR.cat(JR.str(this.DATABASE_CREATION_FAILED_LABEL), JR.str(databaseName)), this, this.METHOD_CREATE, e);
            }
            return JR.cat(JR.str(this.DATABASE_CREATION_FAILED_LABEL), JR.str(databaseName));
        }
        }
    

        public void createConnection()
        {
        {
            this.conn = this.sqlConnectionPool.get(this.getDatabaseConnectionInfoInterface().getUrl());
        }
        if (JR.jcatching)
        {
            SQLException se = (SQLException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                this.logUtil.put(this.SQL_CONNECTION_RETRYING, this, this.METHOD_CREATE_CONNECTION, se);
            }
            {
                Thread.currentThread().sleep(2000);
                if (this.connectAttemptCounter < 10)
                {
                    this.connectAttemptCounter++;
                    this.initialize();
                }
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
                {
                    this.logUtil.put(JR.cat(JR.str(this.SQL_CONNECTION_RETRY), JR.str(se.getMessage())), this, this.METHOD_CREATE_CONNECTION, e);
                }
            }
        }
        }
    

        public void initialize()
        {
        {
            {
                {
                    ClassLoader loader = Thread.currentThread().getContextClassLoader();
                    String jdbcDriverClass = loader.loadClass(this.getDatabaseConnectionInfoInterface().getJdbcDriver());
                    jdbcDriverClass.newInstance();
                }
                if (JR.jcatching)
                {
                    JException e = (JException)(JR.jcaught);
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
                    {
                        this.logUtil.put(JR.cat(JR.str(this.LOAD_JDBC_DRIVER_FAILED_LABEL), JR.str(this.getDatabaseConnectionInfoInterface().getJdbcDriver())), this, this.METHOD_INITIALIZE, e);
                    }
                }
            }
            this.createConnection();
        }
        if (JR.jcatching)
        {
            JException se = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                this.logUtil.put(this.SQL_CONNECTION_FAILED, this, this.METHOD_INITIALIZE, se);
            }
        }
        }
    

        public virtual DatabaseConnectionInfoInterface getDatabaseConnectionInfoInterface()
        {
        return this.databaseConnectionInfoInterface;
        }
    

        public virtual void setDatabaseConnectionInfoInterface(DbConnectionInfo databaseConnectionInfoInterface)
        {
        this.databaseConnectionInfoInterface = databaseConnectionInfoInterface;
        }
    }
}

