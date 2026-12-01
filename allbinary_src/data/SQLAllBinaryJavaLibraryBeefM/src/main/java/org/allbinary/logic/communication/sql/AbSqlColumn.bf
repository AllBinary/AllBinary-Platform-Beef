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

    public class AbSqlColumn : AbSqlTable
    {
        public LogUtil logUtil;
        public String LARGEST_INT_VALUE_IN_COLUMN;
        public String METHOD_GET_LARGETS_INTEGER_IN_COLUMN;
        public String METHOD_GET_COLUMN;
        public String METHOD_GET_COLUMN_WHERE;
        public String INVALID_RESULT;

        public void jfields_AbSqlColumn()
        {
            this.logUtil = LogUtil.getInstance();
            this.LARGEST_INT_VALUE_IN_COLUMN = "\nLargest Int Value in column: ";
            this.METHOD_GET_LARGETS_INTEGER_IN_COLUMN = "getLargestIntegerInColumn";
            this.METHOD_GET_COLUMN = "getColumn";
            this.METHOD_GET_COLUMN_WHERE = "getColumnWhere";
            this.INVALID_RESULT = "-1";
        }
    

        public this(DbConnectionInfo databaseConnectionInfoInterface) : base(databaseConnectionInfoInterface)
        {
            this.jfields_AbSqlColumn();
        
        }
    

        public virtual String getLargestIntegerInColumnWhere(String columnName, String key, String value)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.SELECT);
        stringBuffer.append_(columnName);
        stringBuffer.append_(this.sqlStrings.FROM);
        stringBuffer.append_(this.getTableName());
        stringBuffer.append_(this.sqlStrings.WHERE);
        stringBuffer.append_(key);
        stringBuffer.append_(this.sqlStrings.EQUAL_QUOTE);
        stringBuffer.append_(value);
        stringBuffer.append_(this.sqlStrings.CLOSE_QUOTE);
        String sqlStatement = JR.toString(stringBuffer);
        {
            int32 largest = 0;
            ResultSet rset = this.executeSQLStatement(sqlStatement);
            while (rset.next())
            {
                int32 intValue = rset.getInt(columnName);
                if (intValue > largest)
                {
                    largest = intValue;
                }
            }
            String largestAsString = JR.toString(JR.boxInteger(largest));
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append_(this.sqlStrings.SQL_STATEMENT_LABEL);
                stringBuffer.append_(sqlStatement);
                stringBuffer.append_(this.LARGEST_INT_VALUE_IN_COLUMN);
                stringBuffer.append_(largestAsString);
                this.logUtil.putF(JR.toString(stringBuffer), this, this.METHOD_GET_LARGETS_INTEGER_IN_COLUMN);
            }
            return largestAsString;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                this.logUtil.put(JR.cat(JR.str(this.FAILED_SQL_STATEMENT), JR.str(sqlStatement)), this, this.METHOD_GET_LARGETS_INTEGER_IN_COLUMN, e);
            }
            return this.INVALID_RESULT;
        }
        }
    

        public virtual BasicArrayList getColumn(String columnName)
        {
        BasicArrayList column = new BasicArrayListD();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.SELECT);
        stringBuffer.append_(columnName);
        stringBuffer.append_(this.sqlStrings.FROM);
        stringBuffer.append_(this.getTableName());
        String sqlStatement = JR.toString(stringBuffer);
        {
            ResultSet rset = this.executeSQLStatement(sqlStatement);
            while (rset.next())
            {
                String field = JR.toString(rset.getObject(columnName));
                column.add(field);
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append_(this.sqlStrings.SQL_STATEMENT_LABEL);
                stringBuffer.append_(sqlStatement);
                stringBuffer.append_(this.sqlStrings.COLUMN_VALUE);
                stringBuffer.append_(JR.toString(column));
                this.logUtil.putF(JR.toString(stringBuffer), this, this.METHOD_GET_COLUMN);
            }
            return column;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                this.logUtil.put(JR.cat(JR.str(this.FAILED_SQL_STATEMENT), JR.str(sqlStatement)), this, this.METHOD_GET_COLUMN, e);
            }
            return column;
        }
        }
    

        public virtual BasicArrayList getColumnWhere(String columnName, String key, String value)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.SELECT);
        stringBuffer.append_(columnName);
        stringBuffer.append_(this.sqlStrings.FROM);
        stringBuffer.append_(this.getTableName());
        stringBuffer.append_(this.sqlStrings.WHERE);
        stringBuffer.append_(key);
        stringBuffer.append_(this.sqlStrings.EQUAL_QUOTE);
        stringBuffer.append_(value);
        stringBuffer.append_(this.sqlStrings.CLOSE_QUOTE);
        String sqlStatement = JR.toString(stringBuffer);
        BasicArrayList column = new BasicArrayListD();
        ResultSet rset = null;
        String field = null;
        {
            rset = this.executeSQLStatement(sqlStatement);
            while (rset.next())
            {
                field = JR.toString(rset.getObject(columnName));
                column.add(field);
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append_(this.sqlStrings.SQL_STATEMENT_LABEL);
                stringBuffer.append_(sqlStatement);
                stringBuffer.append_(this.sqlStrings.COLUMN_VALUE);
                stringBuffer.append_(JR.toString(column));
                this.logUtil.putF(JR.toString(stringBuffer), this, this.METHOD_GET_COLUMN_WHERE);
            }
            return column;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                this.logUtil.put(JR.cat(JR.str(this.FAILED_SQL_STATEMENT), JR.str(sqlStatement)), this, this.METHOD_GET_COLUMN_WHERE, e);
            }
            return column;
        }
        }
    }
}

