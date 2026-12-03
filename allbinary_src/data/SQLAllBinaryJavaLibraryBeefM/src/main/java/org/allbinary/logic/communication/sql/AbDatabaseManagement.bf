// Generated Code Do Not Modify
// 
// To change this license header, choose License Headers in Project Properties. 
// To change this template file, choose Tools | Templates 
// and open the template in the editor.  
namespace AllBinary
{

    public class AbDatabaseManagement : AbSqlBean
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public StringMaker sqlCommandLog;
        public String GRANT_ALL;
        public String DOT_STAR;
        public String TO;
        public String AT_LOCALHOST;
        public String IDENTIFIED_BY;
        public String WITH_GRANT_OPTION;
        public String FAILED;
        public String GET_HOST_NAME;
        public String METHOD_ADD_USER;
        public String METHOD_ADD_USERS;
        public String METHOD_ADD_DB;
        public String METHOD_ADD_DATABASES;
        public String METHOD_ADD_TABLES;
        public String UNABLE_TO_CREATE_USER;
        public String UNABLE_TO_CREATE_DATABASE;
        public String UNABLE_TO_CREATE_TABLES;
        public String ADD_TABLES_RESULTS_LABEL;

        public void jfields_AbDatabaseManagement()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.sqlCommandLog = new StringMaker();
            this.GRANT_ALL = "GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON ";
            this.DOT_STAR = ".*";
            this.TO = " TO ";
            this.AT_LOCALHOST = "@localhost";
            this.IDENTIFIED_BY = " IDENTIFIED BY '";
            this.WITH_GRANT_OPTION = "' WITH GRANT OPTION";
            this.FAILED = "Failed";
            this.GET_HOST_NAME = "getHostName()";
            this.METHOD_ADD_USER = "addUser()";
            this.METHOD_ADD_USERS = "addUsers()";
            this.METHOD_ADD_DB = "addDb()";
            this.METHOD_ADD_DATABASES = "addDatabases()";
            this.METHOD_ADD_TABLES = "addTables()";
            this.UNABLE_TO_CREATE_USER = "Unable to Create User: ";
            this.UNABLE_TO_CREATE_DATABASE = "Unable to Create Database: ";
            this.UNABLE_TO_CREATE_TABLES = "Unable to Create Tables";
            this.ADD_TABLES_RESULTS_LABEL = "Add Table Results: ";
        }
    

        public this(DatabaseConnectionInfoInterface databaseConnectionInfoInterface) : base(((DbConnectionInfo)(Object)(databaseConnectionInfoInterface)))
        {
            this.jfields_AbDatabaseManagement();
        
        }
    

        public this(DbConnectionInfo connectionInfo) : base(connectionInfo)
        {
            this.jfields_AbDatabaseManagement();
        
        }
    

        public String getHostName()
        {
        {
            InetAddress addr = InetAddress.getLocalHost();
            return addr.getHostName();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.FAILED, this, this.GET_HOST_NAME, e);
            return null;
        }
        }
    

        public virtual bool addDbUser(String hostName, String db, String userName, String password)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.GRANT_ALL);
        stringBuffer.append_(db);
        stringBuffer.append_(this.DOT_STAR);
        stringBuffer.append_(this.TO);
        stringBuffer.append_(userName);
        stringBuffer.append_(hostName);
        stringBuffer.append_(this.IDENTIFIED_BY);
        stringBuffer.append_(password);
        stringBuffer.append_(this.WITH_GRANT_OPTION);
        String sqlStatement = JR.toString(stringBuffer);
        this.sqlCommandLog.append_(sqlStatement);
        this.sqlCommandLog.append_(this.commonSeps.NEW_LINE);
        base.executeSQLStatement(sqlStatement);
        return true;
        }
    

        public virtual bool addDbUser(String db, String userName, String password)
        {
        {
            this.addDbUser(this.AT_LOCALHOST, db, userName, password);
            String hostName = this.getHostName();
            if (hostName != null)
            {
                this.addDbUser(hostName, db, userName, password);
            }
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(JR.cat(JR.str(this.UNABLE_TO_CREATE_USER), JR.str(userName)), this, this.METHOD_ADD_USER, e);
            return false;
        }
        }
    

        public virtual Object addDb(String db)
        {
        {
            String sqlStatement = JR.cat(JR.str(this.sqlStrings.CREATE_DATABASE), JR.str(db));
            this.sqlCommandLog.append_(sqlStatement);
            this.sqlCommandLog.append_(this.commonSeps.NEW_LINE);
            base.executeSQLStatement(sqlStatement);
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(JR.cat(JR.str(this.UNABLE_TO_CREATE_DATABASE), JR.str(db)), this, this.METHOD_ADD_DB, e);
            return false;
        }
        }
    }
}

