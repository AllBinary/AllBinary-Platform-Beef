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

    public class AbSqlTableUtil
    {
        public LogUtil logUtil;
        public String EXTENSION;
        public String END;
        public String SAVING_BACKUP_PATH;
        public String FILE_LABEL;
        public String METHOD_RESTORE_TABLE;
        public String METHOD_BACKUP_TABLE;
        public String METHOD_BACKUP_FILE;
        public String METHOD_GET_OUTPUT_STREAM;
        public String TABLE_CREATION_SUCCESS;
        public String DROPPED_SUCCESS;
        public String SAVING;
        public String APPENDING;
        public String TABLE_LABEL;
        public String BACKUP_SUCCESS;
        public String ERROR_CREATING;
        public String TOTAL_LABEL;
        public String SECTION_LABEL;
        public String DASH;
        public String PORTION_RESTORED;
        public char16[] specialCharArray;
        public String NEW_LINE;
        public StringUtil stringUtil;
        public CommonStrings commonStrings;
        public CommonSeps commonSeps;
        public SqlStrings sqlStrings;
        public static AbSqlTableUtil instance;

        static this()
        {
            AbSqlTableUtil.instance = new AbSqlTableUtil();
        }

        public this()
        {
            this.jfields_AbSqlTableUtil();
        }

        public void jfields_AbSqlTableUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.EXTENSION = ".adb";
            this.END = "')\n";
            this.SAVING_BACKUP_PATH = "Saving Backup: Path: ";
            this.FILE_LABEL = " File: ";
            this.METHOD_RESTORE_TABLE = "restoreTable()";
            this.METHOD_BACKUP_TABLE = "backupTable()";
            this.METHOD_BACKUP_FILE = "backupFile()";
            this.METHOD_GET_OUTPUT_STREAM = "getOutputStream()";
            this.TABLE_CREATION_SUCCESS = "Table Creation Successful: ";
            this.DROPPED_SUCCESS = " Dropped Successfully";
            this.SAVING = "Saving: ";
            this.APPENDING = "Appending: ";
            this.TABLE_LABEL = "Table: ";
            this.BACKUP_SUCCESS = " Backup Success";
            this.ERROR_CREATING = "Error Creating: ";
            this.TOTAL_LABEL = " Total: ";
            this.SECTION_LABEL = " Section: ";
            this.DASH = " - ";
            this.PORTION_RESTORED = " Portion Restored";
            this.specialCharArray = new char16[] (((char16)'\n'), ((char16)'\f'), ((char16)'\r'));
            this.NEW_LINE = "\\n";
            this.stringUtil = StringUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.commonSeps = CommonSeps.getInstance();
            this.sqlStrings = SqlStrings.getInstance();
        }
    

        public static AbSqlTableUtil getInstance()
        {
        return AbSqlTableUtil.instance;
        }
    

        public OutputStream getOutputStream(String backupPath, String tableName)
        {
        {
            String fileName = JR.cat(JR.str(tableName), JR.str(this.EXTENSION));
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.putF(JR.cat(JR.str(this.SAVING), JR.str(tableName)), this, this.METHOD_GET_OUTPUT_STREAM);
            }
            AbPath backupFilePath = new AbPath(backupPath, fileName);
            AbFile backupFile = AbFile.createAbFile(backupFilePath);
            if (backupFile.exists())
            {
                this.backupFile(backupFilePath, backupPath, tableName);
                backupFile.delete_();
            }
            backupFile.createNewFile();
            OutputStream outputStream = new AbFileOutputStream(backupFile);
            return outputStream;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                this.logUtil.put("Create File", this, this.METHOD_GET_OUTPUT_STREAM, e);
            }
            return null;
        }
        }
    

        public bool backupFile(AbPath path, String backupPath, String tableName)
        {
        {
            Calendar calendar = Calendar.getInstance();
            Object timeLong = JR.boxLong(calendar.getTimeInMillis());
            String time = JR.toString(timeLong);
            StringMaker stringBuffer = new StringMaker();
            String fileName = JR.cat(JR.str(tableName), JR.str(this.EXTENSION));
            stringBuffer.append_(backupPath);
            stringBuffer.append_(AbPathData.getInstance().SEPARATOR);
            stringBuffer.append_(time);
            AbPath backupAbPath = new AbPath(JR.toString(stringBuffer));
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append_(this.SAVING_BACKUP_PATH);
                stringBuffer.append_(backupAbPath.toFileSystemString());
                stringBuffer.append_(this.FILE_LABEL);
                stringBuffer.append_(fileName);
                this.logUtil.putF(JR.toString(stringBuffer), this, this.METHOD_BACKUP_FILE);
            }
            Directory.create(backupAbPath);
            AbFile backupFileBak = AbFile.createAbFile(backupAbPath.toFileSystemString());
            backupFileBak.createNewFile();
            FileUtil.getInstance().copy(path, backupAbPath);
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.METHOD_BACKUP_FILE, e);
            }
            return false;
        }
        }
    

        public String convertNewLines(String value)
        {
        StringMaker stringBuffer = new StringMaker();
        int32 index = 0;
        int32 lastIndex = 0;
        while (index < JString.length(value))
        {
            index = JString.indexOf(value, this.specialCharArray[0], lastIndex);
            if (index != (-1))
            {
                String nextLine = JString.substring(value, lastIndex, index - 1);
                stringBuffer.append_(nextLine);
                stringBuffer.append_(this.NEW_LINE);
                lastIndex = index + 1;
            }
            else
            {
                break;
            }
        }
        if (lastIndex < JString.length(value))
        {
            stringBuffer.append_(JString.substring(value, lastIndex, JString.length(value)));
        }
        return JR.toString(stringBuffer);
        }
    

        public virtual String backupTable(AbSqlTable abSqlTable)
        {
        String tableName = abSqlTable.getTableName();
        {
            int32 count = 0;
            String sqlStatement = JR.cat(JR.str(this.sqlStrings.SELECT_ALL_FROM), JR.str(tableName));
            String path = JR.cat(JR.str(URLGLOBALS.getMainPath()), JR.str(PATH_GLOBALS.getInstance().BACKUP_PATH));
            if (!(Directory.create(new AbPath(path))))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
                {
                    this.logUtil.putF(JR.cat(JR.str(this.ERROR_CREATING), JR.str(path)), this, this.METHOD_BACKUP_TABLE);
                }
            }
            ResultSet rset = abSqlTable.executeSQLStatement(sqlStatement);
            ResultSetMetaData rsmd = rset.getMetaData();
            int32 colNum = rsmd.getColumnCount();
            String QUERY_START = JR.toString(new StringBuilder().append_(this.sqlStrings.INSERT_INTO).append_(tableName).append_(this.sqlStrings.VALUES));
            StringMaker stringBuffer = new StringMaker();
            OutputStream outputStream = this.getOutputStream(path, tableName);
            while (rset.next())
            {
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append_(QUERY_START);
                for (int32 i = 1; i < colNum; i++)
                {
                    String value = rset.getString(i);
                    stringBuffer.append_(this.convertNewLines(value));
                    stringBuffer.append_(this.sqlStrings.SINGLE_QUOTE_COMMA_SEP);
                }
                stringBuffer.append_(rset.getString(colNum));
                stringBuffer.append_(this.END);
                String sqlStatementLine = JR.toString(stringBuffer);
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
                {
                    this.logUtil.putF(JR.cat(JR.str(this.APPENDING), JR.str(sqlStatementLine)), this, this.METHOD_BACKUP_TABLE);
                }
                outputStream.write(JString.getBytes(sqlStatementLine));
            }
            StreamUtil.getInstance().close(outputStream);
            return JR.cat(JR.cat(JR.str(this.TABLE_LABEL), JR.str(tableName)), JR.str(this.BACKUP_SUCCESS));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                this.logUtil.put("Backup Table Failed\nSQL Statement", this, this.METHOD_BACKUP_TABLE, e);
            }
            return JR.cat(JR.cat(JR.str(this.TABLE_LABEL), JR.str(tableName)), " Backup Failed");
        }
        }
    

        public virtual String restoreTable(AbSqlTable abSqlTable, Portion portion)
        {
        String tableName = abSqlTable.getTableName();
        {
            String path = JR.cat(JR.str(URLGLOBALS.getMainPath()), JR.str(PATH_GLOBALS.getInstance().BACKUP_PATH));
            int32 current = portion.getCurrent().intValue();
            if (current == 0)
            {
                if (Directory.create(new AbPath(path)))
                {
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
                    {
                        this.logUtil.putF(JR.cat(JR.str(this.ERROR_CREATING), JR.str(path)), this, this.METHOD_RESTORE_TABLE);
                    }
                }
            }
            AbFile backupFile = AbFile.createAbFile(path, JR.cat(JR.str(tableName), JR.str(this.EXTENSION)));
            BufferedLineReader bufferedLineReader = new BufferedLineReader(backupFile);
            int64 size = bufferedLineReader.getSize();
            int64 section = (size / portion.getTotal().intValue()) + 1;
            int64 start = section * current;
            int64 end = start + section;
            if (end > size)
            {
                end = size;
            }
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(this.TOTAL_LABEL);
            stringBuffer.append_(size);
            stringBuffer.append_(this.SECTION_LABEL);
            stringBuffer.append_(start);
            stringBuffer.append_(this.DASH);
            stringBuffer.append_(end);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.putF(JR.toString(stringBuffer), this, this.METHOD_RESTORE_TABLE);
            }
            bufferedLineReader.readUpToLines(start);
            String line = this.stringUtil.EMPTY_STRING;
            while ((bufferedLineReader.getCurrent() < end) && bufferedLineReader.ready())
            {
                line = bufferedLineReader.readLine();
                if (JString.length(line) > 1)
                {
                    abSqlTable.executeSQLStatement(line);
                }
            }
            stringBuffer.append_(this.commonSeps.SPACE);
            stringBuffer.append_(this.TABLE_LABEL);
            stringBuffer.append_(tableName);
            stringBuffer.append_(this.PORTION_RESTORED);
            return JR.toString(stringBuffer);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                this.logUtil.put("Restore Table Failed\nSQL Statement", this, this.METHOD_RESTORE_TABLE, e);
            }
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(this.TABLE_LABEL);
            stringBuffer.append_(tableName);
            stringBuffer.append_(" Restoration Failed");
            return JR.toString(stringBuffer);
        }
        }
    }
}

