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

    public class InitializerDatabase
    {
        public LogUtil logUtil;
        public String adminDbUserName;
        public String adminDbPassword;
        public String adminJdbcDriver;
        public String adminSchema;
        public String adminServer;
        public String adminPort;
        public DynamicInitDb initDb;
        public const int32 MAXDB = 30;
        public const int32 MAX = 16;
        public const int32 MIN = 4;
        public const int32 MINPASSWORD = 0;

        public void jfields_InitializerDatabase()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(AbeClientInformationInterface abeClientInformation, Map map)
        {
            this.jfields_InitializerDatabase();
        StringMaker stringBuffer = new StringMaker();
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        Set keys = map.keySet();
        Object[] keyArray = keys.toArray();
        int32 size = ((int32)keyArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            String key = ((String)(Object)(keyArray[index]));
            String[] values = ((String[])(Object)(map.get(key)));
            hashMap.put(JString.newString(key), JString.newString(values[0]));
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append_("key: ");
            stringBuffer.append_(key);
            stringBuffer.append_(" Value: ");
            stringBuffer.append_(values[0]);
            this.logUtil.putF(JR.toString(stringBuffer), this, "getFormData()");
        }
        this.getFormData(abeClientInformation, hashMap);
        }
    

        public this(AbeClientInformationInterface abeClientInformation, HashMap initHashMap)
        {
            this.jfields_InitializerDatabase();
        this.getFormData(abeClientInformation, initHashMap);
        }
    

        public virtual void getFormData(AbeClientInformationInterface abeClientInformation, HashMap hashMap)
        {
        {
            InitializerData initializerData = InitializerData.getInstance();
            this.setAdminDbUserName(((String)(Object)(hashMap.get(initializerData.DBUSER))));
            this.setAdminDbPassword(((String)(Object)(hashMap.get(initializerData.DBPASSWORD))));
            this.setAdminJdbcDriver(((String)(Object)(hashMap.get(initializerData.ADMINJDBCDRIVER))));
            this.setAdminSchema(((String)(Object)(hashMap.get(initializerData.ADMINSCHEMA))));
            this.setAdminServer(((String)(Object)(hashMap.get(initializerData.ADMINSERVER))));
            this.setAdminPort(((String)(Object)(hashMap.get(initializerData.ADMINPORT))));
            DbConnectionInfo dbConnectionInfo = new DbConnectionInfo();
            String adminDbName = StringUtil.getInstance().EMPTY_STRING;
            dbConnectionInfo.setJdbcDriver(this.getAdminJdbcDriver());
            dbConnectionInfo.setName(adminDbName);
            dbConnectionInfo.setUserName(this.getAdminDbUserName());
            dbConnectionInfo.setPassword(this.getAdminDbPassword());
            dbConnectionInfo.setSchema(this.getAdminSchema());
            dbConnectionInfo.setServer(this.getAdminServer());
            dbConnectionInfo.setPort(this.getAdminPort());
            this.initDb = new DynamicInitDb(abeClientInformation, ((DatabaseConnectionInfoInterface)(Object)(dbConnectionInfo)));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put("Unable to get form data", this, "getFormData()", e);
        }
        }
    

        public bool isJdbcDriverValid(String jdbcDriverClassPathString)
        {
        {
            String.forName(jdbcDriverClassPathString).newInstance();
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.IS_VALID, e);
            }
            return false;
        }
        }
    

        public virtual bool isValid()
        {
        bool isValid = true;
        if (!(this.isJdbcDriverValid(this.adminJdbcDriver)))
        {
            isValid = false;
        }
        StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
        if (!(stringValidationUtil.isValidRequired(this.adminDbUserName, InitializerDatabase.MIN, InitializerDatabase.MAX)))
        {
            isValid = false;
        }
        if (!(stringValidationUtil.isValidNotRequired(this.adminDbPassword, InitializerDatabase.MINPASSWORD, InitializerDatabase.MAX)))
        {
            isValid = false;
        }
        return isValid;
        }
    

        public String getJdbcDriverValidationInfo(String jdbcDriver)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("The JDBC driver (");
        stringBuffer.append_(jdbcDriver);
        stringBuffer.append_(") you have provided is not valid.<br/>");
        return JR.toString(stringBuffer);
        }
    

        public virtual String getInvalidInfo()
        {
        bool isValid = true;
        bool isJdbcDriversValid = true;
        StringMaker stringBuffer = new StringMaker();
        if (!(this.isJdbcDriverValid(this.adminJdbcDriver)))
        {
            isJdbcDriversValid = false;
            stringBuffer.append_(this.getJdbcDriverValidationInfo(this.getAdminJdbcDriver()));
        }
        StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
        if (!(stringValidationUtil.isValidRequired(this.adminDbUserName, InitializerDatabase.MIN, InitializerDatabase.MAX)))
        {
            stringBuffer.append_(JR.cat(JR.cat(JR.cat(JR.cat("Admin username should be < ", JR.str(InitializerDatabase.MAX)), " and > "), JR.str(InitializerDatabase.MIN)), " characters in length.<br />"));
        }
        if (!(stringValidationUtil.isValidNotRequired(this.adminDbPassword, InitializerDatabase.MINPASSWORD, InitializerDatabase.MAX)))
        {
            stringBuffer.append_(JR.cat(JR.cat(JR.cat(JR.cat("Admin password should be < ", JR.str(InitializerDatabase.MAX)), " and > "), JR.str(InitializerDatabase.MINPASSWORD)), " characters in length.<br />"));
        }
        if (!(isJdbcDriversValid))
        {
            stringBuffer.append_(InitializerData.getInstance().getJdbcDriverSolutionInfo());
        }
        return JR.toString(stringBuffer);
        }
    

        public virtual bool createUsers()
        {
        {
            this.initDb.addUsers();
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put("Unable to Create Users", this, "createUsers()", e);
            return false;
        }
        }
    

        public virtual bool createDatabases()
        {
        {
            this.initDb.addDatabases();
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put("Unable to Create Databases", this, "createDatabases()", e);
            return false;
        }
        }
    

        public virtual bool createTables()
        {
        {
            this.initDb.addTables();
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put("Unable to Create Tables", this, "createTables()", e);
            return false;
        }
        }
    

        public virtual String getAdminDbUserName()
        {
        return this.adminDbUserName;
        }
    

        public virtual void setAdminDbUserName(String adminDbUserName)
        {
        this.adminDbUserName = adminDbUserName;
        }
    

        public virtual String getAdminDbPassword()
        {
        return this.adminDbPassword;
        }
    

        public virtual void setAdminDbPassword(String adminDbPassword)
        {
        this.adminDbPassword = adminDbPassword;
        }
    

        public virtual String getAdminJdbcDriver()
        {
        return this.adminJdbcDriver;
        }
    

        public virtual void setAdminJdbcDriver(String adminJdbcDriver)
        {
        this.adminJdbcDriver = adminJdbcDriver;
        }
    

        public virtual String getAdminSchema()
        {
        return this.adminSchema;
        }
    

        public virtual void setAdminSchema(String adminSchema)
        {
        this.adminSchema = adminSchema;
        }
    

        public virtual String getAdminServer()
        {
        return this.adminServer;
        }
    

        public virtual void setAdminServer(String adminServer)
        {
        this.adminServer = adminServer;
        }
    

        public virtual String getAdminPort()
        {
        return this.adminPort;
        }
    

        public virtual void setAdminPort(String adminPort)
        {
        this.adminPort = adminPort;
        }
    }
}

