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

    public class Initializer
    {
        public LogUtil logUtil;
        public String userJdbcDriver;
        public String userName;
        public String userUserName;
        public String userPassword;
        public String userSchema;
        public String userServer;
        public String userPort;
        public String historyJdbcDriver;
        public String historyName;
        public String historyUserName;
        public String historyPassword;
        public String historySchema;
        public String historyServer;
        public String historyPort;
        public String logJdbcDriver;
        public String logName;
        public String logUserName;
        public String logPassword;
        public String logSchema;
        public String logServer;
        public String logPort;
        public String inventoryJdbcDriver;
        public String inventoryName;
        public String inventoryUserName;
        public String inventoryPassword;
        public String inventorySchema;
        public String inventoryServer;
        public String inventoryPort;
        public String staticPagesJdbcDriver;
        public String staticPagesName;
        public String staticPagesUserName;
        public String staticPagesPassword;
        public String staticPagesSchema;
        public String staticPagesServer;
        public String staticPagesPort;
        public const int32 MAXDB = 30;
        public const int32 MAX = 16;
        public const int32 MIN = 4;
        public const int32 MINPASSWORD = 0;

        public void jfields_Initializer()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(Map map)
        {
            this.jfields_Initializer();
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
        this.getFormData(hashMap);
        }
    

        public this(HashMap initHashMap)
        {
            this.jfields_Initializer();
        this.getFormData(initHashMap);
        }
    

        public virtual void getFormData(HashMap hashMap)
        {
        {
            InitializerData initializerData = InitializerData.getInstance();
            this.userJdbcDriver = ((String)(Object)(hashMap.get(initializerData.CUSTOMERJDBCDRIVER)));
            this.userName = ((String)(Object)(hashMap.get(initializerData.CUSTOMERNAME)));
            this.userUserName = ((String)(Object)(hashMap.get(initializerData.CUSTOMERUSERNAME)));
            this.userPassword = ((String)(Object)(hashMap.get(initializerData.CUSTOMERPASSWORD)));
            this.userSchema = ((String)(Object)(hashMap.get(initializerData.CUSTOMERSCHEMA)));
            this.userServer = ((String)(Object)(hashMap.get(initializerData.CUSTOMERSERVER)));
            this.userPort = ((String)(Object)(hashMap.get(initializerData.CUSTOMERPORT)));
            this.historyJdbcDriver = ((String)(Object)(hashMap.get(initializerData.HISTORYJDBCDRIVER)));
            this.historyName = ((String)(Object)(hashMap.get(initializerData.HISTORYNAME)));
            this.historyUserName = ((String)(Object)(hashMap.get(initializerData.HISTORYUSERNAME)));
            this.historyPassword = ((String)(Object)(hashMap.get(initializerData.HISTORYPASSWORD)));
            this.historySchema = ((String)(Object)(hashMap.get(initializerData.HISTORYSCHEMA)));
            this.historyServer = ((String)(Object)(hashMap.get(initializerData.HISTORYSERVER)));
            this.historyPort = ((String)(Object)(hashMap.get(initializerData.HISTORYPORT)));
            this.logJdbcDriver = ((String)(Object)(hashMap.get(initializerData.LOGJDBCDRIVER)));
            this.logName = ((String)(Object)(hashMap.get(initializerData.LOGNAME)));
            this.logUserName = ((String)(Object)(hashMap.get(initializerData.LOGUSERNAME)));
            this.logPassword = ((String)(Object)(hashMap.get(initializerData.LOGPASSWORD)));
            this.logSchema = ((String)(Object)(hashMap.get(initializerData.LOGSCHEMA)));
            this.logServer = ((String)(Object)(hashMap.get(initializerData.LOGSERVER)));
            this.logPort = ((String)(Object)(hashMap.get(initializerData.LOGPORT)));
            this.inventoryJdbcDriver = ((String)(Object)(hashMap.get(initializerData.INVENTORYJDBCDRIVER)));
            this.inventoryName = ((String)(Object)(hashMap.get(initializerData.INVENTORYNAME)));
            this.inventoryUserName = ((String)(Object)(hashMap.get(initializerData.INVENTORYUSERNAME)));
            this.inventoryPassword = ((String)(Object)(hashMap.get(initializerData.INVENTORYPASSWORD)));
            this.inventorySchema = ((String)(Object)(hashMap.get(initializerData.INVENTORYSCHEMA)));
            this.inventoryServer = ((String)(Object)(hashMap.get(initializerData.INVENTORYSERVER)));
            this.inventoryPort = ((String)(Object)(hashMap.get(initializerData.INVENTORYPORT)));
            this.staticPagesJdbcDriver = ((String)(Object)(hashMap.get(initializerData.STATICPAGESJDBCDRIVER)));
            this.staticPagesName = ((String)(Object)(hashMap.get(initializerData.STATICPAGESNAME)));
            this.staticPagesUserName = ((String)(Object)(hashMap.get(initializerData.STATICPAGESUSERNAME)));
            this.staticPagesPassword = ((String)(Object)(hashMap.get(initializerData.STATICPAGESPASSWORD)));
            this.staticPagesSchema = ((String)(Object)(hashMap.get(initializerData.STATICPAGESSCHEMA)));
            this.staticPagesServer = ((String)(Object)(hashMap.get(initializerData.STATICPAGESSERVER)));
            this.staticPagesPort = ((String)(Object)(hashMap.get(initializerData.STATICPAGESPORT)));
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
        if (!(this.isJdbcDriverValid(this.userJdbcDriver)))
        {
            isValid = false;
        }
        StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
        if (!(stringValidationUtil.isValidRequired(this.userName, Initializer.MIN, Initializer.MAXDB)))
        {
            isValid = false;
        }
        if (!(stringValidationUtil.isValidRequired(this.userUserName, Initializer.MIN, Initializer.MAX)))
        {
            isValid = false;
        }
        if (!(stringValidationUtil.isValidNotRequired(this.userPassword, Initializer.MINPASSWORD, Initializer.MAX)))
        {
            isValid = false;
        }
        if (!(this.isJdbcDriverValid(this.historyJdbcDriver)))
        {
            isValid = false;
        }
        if (!(stringValidationUtil.isValidRequired(this.historyName, Initializer.MIN, Initializer.MAXDB)))
        {
            isValid = false;
        }
        if (!(stringValidationUtil.isValidRequired(this.historyUserName, Initializer.MIN, Initializer.MAX)))
        {
            isValid = false;
        }
        if (!(stringValidationUtil.isValidNotRequired(this.historyPassword, Initializer.MINPASSWORD, Initializer.MAX)))
        {
            isValid = false;
        }
        if (!(this.isJdbcDriverValid(this.logJdbcDriver)))
        {
            isValid = false;
        }
        if (!(stringValidationUtil.isValidRequired(this.logName, Initializer.MIN, Initializer.MAXDB)))
        {
            isValid = false;
        }
        if (!(stringValidationUtil.isValidRequired(this.logUserName, Initializer.MIN, Initializer.MAX)))
        {
            isValid = false;
        }
        if (!(stringValidationUtil.isValidNotRequired(this.logPassword, Initializer.MINPASSWORD, Initializer.MAX)))
        {
            isValid = false;
        }
        if (!(this.isJdbcDriverValid(this.inventoryJdbcDriver)))
        {
            isValid = false;
        }
        if (!(stringValidationUtil.isValidRequired(this.inventoryName, Initializer.MIN, Initializer.MAXDB)))
        {
            isValid = false;
        }
        if (!(stringValidationUtil.isValidRequired(this.inventoryUserName, Initializer.MIN, Initializer.MAX)))
        {
            isValid = false;
        }
        if (!(stringValidationUtil.isValidNotRequired(this.inventoryPassword, Initializer.MINPASSWORD, Initializer.MAX)))
        {
            isValid = false;
        }
        if (!(this.isJdbcDriverValid(this.staticPagesJdbcDriver)))
        {
            isValid = false;
        }
        if (!(stringValidationUtil.isValidRequired(this.staticPagesName, Initializer.MIN, Initializer.MAXDB)))
        {
            isValid = false;
        }
        if (!(stringValidationUtil.isValidRequired(this.staticPagesUserName, Initializer.MIN, Initializer.MAX)))
        {
            isValid = false;
        }
        if (!(stringValidationUtil.isValidNotRequired(this.staticPagesPassword, Initializer.MINPASSWORD, Initializer.MAX)))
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
    

        public String getJdbcDriverSolutionInfo()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>");
        stringBuffer.append_("1. A JDBC driver you specified is not in your classpath.<br/>");
        stringBuffer.append_("Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>");
        stringBuffer.append_("Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>");
        stringBuffer.append_("Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>");
        stringBuffer.append_("2. The JDBC driver you specified does not exit.<br/>");
        stringBuffer.append_("Solution: Get a JDBC driver. <br/>");
        stringBuffer.append_("3. The JDBC driver you specified is not valid.<br/>");
        stringBuffer.append_("Solution: Use a valid JDBC driver.<p/>");
        return JR.toString(stringBuffer);
        }
    

        public virtual String getInvalidInfo()
        {
        bool isJdbcDriversValid = true;
        StringMaker stringBuffer = new StringMaker();
        if (!(this.isJdbcDriverValid(this.userJdbcDriver)))
        {
            isJdbcDriversValid = false;
            stringBuffer.append_(this.getJdbcDriverValidationInfo(this.userJdbcDriver));
        }
        StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
        if (!(stringValidationUtil.isValidRequired(this.userName, Initializer.MIN, Initializer.MAXDB)))
        {
            stringBuffer.append_(JR.cat(JR.cat(JR.cat(JR.cat("User db name should be < ", JR.str(Initializer.MAXDB)), " and > "), JR.str(Initializer.MIN)), " characters in length.<br />"));
        }
        if (!(stringValidationUtil.isValidRequired(this.userUserName, Initializer.MIN, Initializer.MAX)))
        {
            stringBuffer.append_(JR.cat(JR.cat(JR.cat(JR.cat("User db username should be < ", JR.str(Initializer.MAX)), " and > "), JR.str(Initializer.MIN)), " characters in length.<br />"));
        }
        if (!(stringValidationUtil.isValidNotRequired(this.userPassword, Initializer.MINPASSWORD, Initializer.MAX)))
        {
            stringBuffer.append_(JR.cat(JR.cat(JR.cat(JR.cat("User DB password should be < ", JR.str(Initializer.MAX)), " and > "), JR.str(Initializer.MINPASSWORD)), " characters in length.<br />"));
        }
        if (!(this.isJdbcDriverValid(this.historyJdbcDriver)))
        {
            isJdbcDriversValid = false;
            stringBuffer.append_(this.getJdbcDriverValidationInfo(this.historyJdbcDriver));
        }
        if (!(stringValidationUtil.isValidRequired(this.historyName, Initializer.MIN, Initializer.MAXDB)))
        {
            stringBuffer.append_(JR.cat(JR.cat(JR.cat(JR.cat("History db should be < ", JR.str(Initializer.MAXDB)), " and > "), JR.str(Initializer.MIN)), " characters in length.<br />"));
        }
        if (!(stringValidationUtil.isValidRequired(this.historyUserName, Initializer.MIN, Initializer.MAX)))
        {
            stringBuffer.append_(JR.cat(JR.cat(JR.cat(JR.cat("History db username should be < ", JR.str(Initializer.MAX)), " and > "), JR.str(Initializer.MIN)), " characters in length.<br />"));
        }
        if (!(stringValidationUtil.isValidNotRequired(this.historyPassword, Initializer.MINPASSWORD, Initializer.MAX)))
        {
            stringBuffer.append_(JR.cat(JR.cat(JR.cat(JR.cat("History db password should be < ", JR.str(Initializer.MAX)), " and > "), JR.str(Initializer.MINPASSWORD)), " characters in length.<br />"));
        }
        if (!(this.isJdbcDriverValid(this.logJdbcDriver)))
        {
            isJdbcDriversValid = false;
            stringBuffer.append_(this.getJdbcDriverValidationInfo(this.logJdbcDriver));
        }
        if (!(stringValidationUtil.isValidRequired(this.logName, Initializer.MIN, Initializer.MAXDB)))
        {
            stringBuffer.append_(JR.cat(JR.cat(JR.cat(JR.cat("Log db should be < ", JR.str(Initializer.MAXDB)), " and > "), JR.str(Initializer.MIN)), " characters in length.<br />"));
        }
        if (!(stringValidationUtil.isValidRequired(this.logUserName, Initializer.MIN, Initializer.MAX)))
        {
            stringBuffer.append_(JR.cat(JR.cat(JR.cat(JR.cat("Log db username should be < ", JR.str(Initializer.MAX)), " and > "), JR.str(Initializer.MIN)), " characters in length.<br />"));
        }
        if (!(stringValidationUtil.isValidNotRequired(this.logPassword, Initializer.MINPASSWORD, Initializer.MAX)))
        {
            stringBuffer.append_(JR.cat(JR.cat(JR.cat(JR.cat("Log db password should be < ", JR.str(Initializer.MAX)), " and > "), JR.str(Initializer.MINPASSWORD)), " characters in length.<br />"));
        }
        if (!(this.isJdbcDriverValid(this.inventoryJdbcDriver)))
        {
            isJdbcDriversValid = false;
            stringBuffer.append_(this.getJdbcDriverValidationInfo(this.inventoryJdbcDriver));
        }
        if (!(stringValidationUtil.isValidRequired(this.inventoryName, Initializer.MIN, Initializer.MAXDB)))
        {
            stringBuffer.append_(JR.cat(JR.cat(JR.cat(JR.cat("Inventory db should be < ", JR.str(Initializer.MAXDB)), " and > "), JR.str(Initializer.MIN)), " characters in length.<br />"));
        }
        if (!(stringValidationUtil.isValidRequired(this.inventoryUserName, Initializer.MIN, Initializer.MAX)))
        {
            stringBuffer.append_(JR.cat(JR.cat(JR.cat(JR.cat("Inventory db username should be < ", JR.str(Initializer.MAX)), " and > "), JR.str(Initializer.MIN)), " characters in length.<br />"));
        }
        if (!(stringValidationUtil.isValidNotRequired(this.inventoryPassword, Initializer.MINPASSWORD, Initializer.MAX)))
        {
            stringBuffer.append_(JR.cat(JR.cat(JR.cat(JR.cat("Inventory DB password should be < ", JR.str(Initializer.MAX)), " and > "), JR.str(Initializer.MINPASSWORD)), " characters in length.<br />"));
        }
        if (!(this.isJdbcDriverValid(this.staticPagesJdbcDriver)))
        {
            isJdbcDriversValid = false;
            stringBuffer.append_(this.getJdbcDriverValidationInfo(this.staticPagesJdbcDriver));
        }
        if (!(stringValidationUtil.isValidRequired(this.staticPagesName, Initializer.MIN, Initializer.MAXDB)))
        {
            stringBuffer.append_(JR.cat(JR.cat(JR.cat(JR.cat("Static Pages db should be < ", JR.str(Initializer.MAXDB)), " and > "), JR.str(Initializer.MIN)), " characters in length.<br />"));
        }
        if (!(stringValidationUtil.isValidRequired(this.staticPagesUserName, Initializer.MIN, Initializer.MAX)))
        {
            stringBuffer.append_(JR.cat(JR.cat(JR.cat(JR.cat("Static Pages db username should be < ", JR.str(Initializer.MAX)), " and > "), JR.str(Initializer.MIN)), " characters in length.<br />"));
        }
        if (!(stringValidationUtil.isValidNotRequired(this.staticPagesPassword, Initializer.MINPASSWORD, Initializer.MAX)))
        {
            stringBuffer.append_(JR.cat(JR.cat(JR.cat(JR.cat("Static Pages DB password should be < ", JR.str(Initializer.MAX)), " and > "), JR.str(Initializer.MINPASSWORD)), " characters in length.<br />"));
        }
        if (!(isJdbcDriversValid))
        {
            stringBuffer.append_(this.getJdbcDriverSolutionInfo());
        }
        return JR.toString(stringBuffer);
        }
    

        public virtual void set()
        {
        this.logUtil.putF("Creating DB connection files", this, "set()");
        UserDbInitInfo userDbInitInfo = new UserDbInitInfo(false);
        userDbInitInfo.setJdbcDriver(this.userJdbcDriver);
        userDbInitInfo.setName(this.userName);
        userDbInitInfo.setUserName(this.userUserName);
        userDbInitInfo.setPassword(this.userPassword);
        userDbInitInfo.setSchema(this.userSchema);
        userDbInitInfo.setServer(this.userServer);
        userDbInitInfo.setPort(this.userPort);
        userDbInitInfo.setHasRead(true);
        userDbInitInfo.write();
        HistoryDbInitInfo historyDbInitInfo = new HistoryDbInitInfo(false);
        historyDbInitInfo.setJdbcDriver(this.historyJdbcDriver);
        historyDbInitInfo.setName(this.historyName);
        historyDbInitInfo.setUserName(this.historyUserName);
        historyDbInitInfo.setPassword(this.historyPassword);
        historyDbInitInfo.setSchema(this.historySchema);
        historyDbInitInfo.setServer(this.historyServer);
        historyDbInitInfo.setPort(this.historyPort);
        historyDbInitInfo.setHasRead(true);
        historyDbInitInfo.write();
        LogDbInitInfo logDbInitInfo = new LogDbInitInfo(false);
        logDbInitInfo.setJdbcDriver(this.logJdbcDriver);
        logDbInitInfo.setName(this.logName);
        logDbInitInfo.setUserName(this.logUserName);
        logDbInitInfo.setPassword(this.logPassword);
        logDbInitInfo.setSchema(this.logSchema);
        logDbInitInfo.setServer(this.logServer);
        logDbInitInfo.setPort(this.logPort);
        logDbInitInfo.setHasRead(true);
        logDbInitInfo.write();
        StaticPagesDbInitInfo staticPagesDbInitInfo = new StaticPagesDbInitInfo(false);
        staticPagesDbInitInfo.setJdbcDriver(this.staticPagesJdbcDriver);
        staticPagesDbInitInfo.setName(this.staticPagesName);
        staticPagesDbInitInfo.setUserName(this.staticPagesUserName);
        staticPagesDbInitInfo.setPassword(this.staticPagesPassword);
        staticPagesDbInitInfo.setSchema(this.staticPagesSchema);
        staticPagesDbInitInfo.setServer(this.staticPagesServer);
        staticPagesDbInitInfo.setPort(this.staticPagesPort);
        staticPagesDbInitInfo.setHasRead(true);
        staticPagesDbInitInfo.write();
        InventoryDbInitInfo inventoryDbInitInfo = new InventoryDbInitInfo(false);
        inventoryDbInitInfo.setJdbcDriver(this.inventoryJdbcDriver);
        inventoryDbInitInfo.setName(this.inventoryName);
        inventoryDbInitInfo.setUserName(this.inventoryUserName);
        inventoryDbInitInfo.setPassword(this.inventoryPassword);
        inventoryDbInitInfo.setSchema(this.inventorySchema);
        inventoryDbInitInfo.setServer(this.inventoryServer);
        inventoryDbInitInfo.setPort(this.inventoryPort);
        inventoryDbInitInfo.setHasRead(true);
        inventoryDbInitInfo.write();
        this.logUtil.putF("Created DB connection files", this, "set()");
        }
    }
}

