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

    public class UserEntity : AbSqlBean, UserEntityInterface
    {
        public LogUtil logUtil;
        public String tableName;
        public String COMMAND_SUCCESS_FOR_USER;
        public String PASSWORD_LABEL;
        public String EQUALS;
        public String COMMAND_SUCCESS_BUT_LOGIN_FAILED;
        public String INVALID_PASSWORD_LABEL;
        public String NOT_EQUAL;
        public String END_QUOTES;

        public void jfields_UserEntity()
        {
            this.logUtil = LogUtil.getInstance();
            this.tableName = "user";
            this.COMMAND_SUCCESS_FOR_USER = "Command Success for user: ";
            this.PASSWORD_LABEL = " Password: ";
            this.EQUALS = "==";
            this.COMMAND_SUCCESS_BUT_LOGIN_FAILED = "Command Success but login failed for user: ";
            this.INVALID_PASSWORD_LABEL = " Password: \n\"";
            this.NOT_EQUAL = "\"!=\"";
            this.END_QUOTES = CommonSeps.getInstance().QUOTE;
        }
    

        public this() : base(new UserDbInitInfo())
        {
            this.jfields_UserEntity();
        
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
    

        public virtual BasicArrayList getAdministrators()
        {
        return this.getUsersWithRole(UserRoleFactory.getInstance().ADMINISTRATOR);
        }
    

        public virtual BasicArrayList getStoreManagers(StoreFrontInterface storeFrontInterface)
        {
        HashMap keysAndValues = StdUtil.getInstance().createHashMap();
        BasicArrayList usersVector = new BasicArrayListD();
        keysAndValues.put(JString.toString(UserRoleData.NAME), JR.toString(UserRoleFactory.getInstance().STOREMANAGER));
        keysAndValues.put(UserData.PERMISSIONS, storeFrontInterface.getName());
        BasicArrayList usersHashMapVector = base.getRows(keysAndValues);
        int32 size = usersHashMapVector.size();
        for (int32 i = 0; i < size; i++)
        {
            HashMap userHashMap = ((HashMap)(Object)(usersHashMapVector.get(i)));
            if (userHashMap != null)
            {
                usersVector.add(new User(userHashMap));
            }
        }
        return usersVector;
        }
    

        public virtual BasicArrayList getCustomers()
        {
        return this.getUsersWithRole(UserRoleFactory.getInstance().CUSTOMER);
        }
    

        public virtual BasicArrayList getUsersWithRole(UserRole userRole)
        {
        HashMap keysAndValues = StdUtil.getInstance().createHashMap();
        BasicArrayList usersVector = new BasicArrayListD();
        keysAndValues.put(JString.toString(UserRoleData.NAME), JR.toString(userRole));
        BasicArrayList usersHashMapVector = base.getRows(keysAndValues);
        int32 size = usersHashMapVector.size();
        for (int32 index = 0; index < size; index++)
        {
            HashMap userHashMap = ((HashMap)(Object)(usersHashMapVector.get(index)));
            if (userHashMap != null)
            {
                usersVector.add(new User(userHashMap));
            }
        }
        return usersVector;
        }
    

        public virtual BasicArrayList getUsers(StoreFrontInterface storeFrontInterface)
        {
        HashMap keysAndValues = StdUtil.getInstance().createHashMap();
        BasicArrayList usersVector = new BasicArrayListD();
        keysAndValues.put(StoreFrontData.getInstance().NAME, storeFrontInterface.getName());
        BasicArrayList usersHashMapVector = base.getRows(keysAndValues);
        int32 size = usersHashMapVector.size();
        for (int32 index = 0; index < size; index++)
        {
            HashMap userHashMap = ((HashMap)(Object)(usersHashMapVector.get(index)));
            if (userHashMap != null)
            {
                usersVector.add(new User(userHashMap));
            }
        }
        return usersVector;
        }
    

        public virtual UserInterface getUser(String userName)
        {
        HashMap row = StdUtil.getInstance().createHashMap();
        row.put(UserData.USERNAME, userName);
        HashMap userHashMap = base.getRow(row);
        if (userHashMap != null)
        {
            return CreateUserFactory.getInstance(userHashMap);
        }
        else
        {
            return null;
        }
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
    

        public virtual String login(String userName, String password)
        {
        {
            int32 isUserNameAndPasswordCorrect = 0;
            String result = base.getField(UserData.USERNAME, userName, UserData.PASSWORD);
            String encryption = base.getField(UserData.USERNAME, userName, EntryData.getInstance().ENCRYPTION);
            if ((encryption != null) && (JString.compareTo(encryption, this.stringUtil.EMPTY_STRING) != 0))
            {
                isUserNameAndPasswordCorrect = JString.compareTo(result, new SuperCrypt(JR.intValue(JR.boxInteger(encryption))).encrypt(password));
            }
            else
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
                {
                    this.logUtil.putF(JR.cat(JR.cat("Command Success but login failed for user: ", JR.str(userName)), " because user did not exist"), this, "login");
                }
                return GLOBALS2.LOGINFAILED;
            }
            if (isUserNameAndPasswordCorrect == 0)
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
                {
                    StringMaker stringBuffer = new StringMaker();
                    stringBuffer.append_(this.COMMAND_SUCCESS_FOR_USER);
                    stringBuffer.append_(userName);
                    stringBuffer.append_(this.PASSWORD_LABEL);
                    stringBuffer.append_(password);
                    stringBuffer.append_(this.EQUALS);
                    stringBuffer.append_(result);
                    this.logUtil.putF(JR.toString(stringBuffer), this, "login");
                }
                return GLOBALS2.LOGINSUCCESS;
            }
            else
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
                {
                    StringMaker stringBuffer = new StringMaker();
                    stringBuffer.append_(this.COMMAND_SUCCESS_BUT_LOGIN_FAILED);
                    stringBuffer.append_(userName);
                    stringBuffer.append_(this.INVALID_PASSWORD_LABEL);
                    stringBuffer.append_(new SuperCrypt(JR.intValue(JR.boxInteger(encryption))).encrypt(password));
                    stringBuffer.append_(this.NOT_EQUAL);
                    stringBuffer.append_(result);
                    stringBuffer.append_(this.END_QUOTES);
                    this.logUtil.putF(JR.toString(stringBuffer), this, "login");
                }
                return GLOBALS2.LOGINFAILED;
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, "login", e);
            }
            return "Error";
        }
        }
    

        public virtual void update(String userName, HashMap updatedValues)
        {
        base.updateWhere(UserData.USERNAME, userName, updatedValues);
        }
    

        public virtual String dropTables()
        {
        return base.dropTable();
        }
    

        public String createTableStatement()
        {
        EntryData entryData = EntryData.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.CREATE_TABLE).append_(this.tableName).append_(this.sqlStrings.START).append_(UserData.USERNAME).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(UserData.PREFIXNAME).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_(UserData.FIRSTNAME).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_(UserData.LASTNAME).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_(UserData.MIDDLENAME).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_(UserData.SUFFIXNAME).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_(UserData.COMPANY).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_(UserData.POSITIONATCOMPANY).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_(UserData.MAINEMAIL).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(UserData.SECONDARYEMAIL).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_(UserData.HOMEPHONE).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_(UserData.CELLPHONE).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_(UserData.WORKPHONE).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_(UserData.OTHERCONTACT).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_(UserData.ELECTRONICDEVICE).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_(UserData.FAX).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_(JString.toString(UserRoleData.NAME)).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(UserData.CONFIGURATION).append_(this.sqlTypeStrings.BLOB_NOT_NULL).append_(UserData.PERMISSIONS).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_(entryData.ENCRYPTION).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(UserData.SECRET).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_(UserData.PASSWORD).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(entryData.ENABLE).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_(entryData.TIMECREATED).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(entryData.LASTMODIFIED).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(this.sqlStrings.PRIMARY_KEY).append_(UserData.USERNAME).append_(this.sqlStrings.END);
        return JR.toString(stringBuffer);
        }
    

        public virtual String createTable()
        {
        return base.createTable(this.createTableStatement());
        }
    

        public override String dropTable()
        {
        return base.dropTable();
        }
    }
}

