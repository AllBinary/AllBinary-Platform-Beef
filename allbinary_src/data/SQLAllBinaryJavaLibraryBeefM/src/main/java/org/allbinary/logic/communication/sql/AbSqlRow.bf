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

    public class AbSqlRow : AbSqlColumn
    {
        public LogUtil logUtil;
        public String EQUAL_QUOTE;
        public String ESCAPE_QUOTES;
        public String GET_ROW;
        public String METHOD_GET_ROW;
        public String METHOD_GET_ROWS;
        public String METHOD_GET_ALL_ROWS;
        public String METHOD_UPDATE_WHERE;
        public String METHOD_GET_ROWS_WHERE_BETWEEN;
        public String METHOD_DELETE_WHERE;
        public String ROW_VALUE_LABEL;
        public String ROW_VALUES_LABEL;
        public String NO_RESULTS_IN_RESULT_SET;
        public String COLUMN_NAME_LABEL;
        public String INSERT_END;

        public void jfields_AbSqlRow()
        {
            this.logUtil = LogUtil.getInstance();
            this.EQUAL_QUOTE = "=\"";
            this.ESCAPE_QUOTES = "\\\"";
            this.GET_ROW = "Row Value: ";
            this.METHOD_GET_ROW = "getRow()";
            this.METHOD_GET_ROWS = "getRows()";
            this.METHOD_GET_ALL_ROWS = "getAllRows()";
            this.METHOD_UPDATE_WHERE = "updateWhere()";
            this.METHOD_GET_ROWS_WHERE_BETWEEN = "getRowsWhereBetween()";
            this.METHOD_DELETE_WHERE = "deleteWhere()";
            this.ROW_VALUE_LABEL = "Row Value: ";
            this.ROW_VALUES_LABEL = "Row Values: ";
            this.NO_RESULTS_IN_RESULT_SET = "No Results in ResultSet";
            this.COLUMN_NAME_LABEL = "columnName: ";
            this.INSERT_END = "')";
        }
    

        public this(DbConnectionInfo databaseConnectionInfoInterface) : base(databaseConnectionInfoInterface)
        {
            this.jfields_AbSqlRow();
        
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
    

        public virtual void updateWhere(String key, String value, HashMap updatedKeyValuePairs)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.UPDATE);
        stringBuffer.append_(this.getTableName());
        stringBuffer.append_(this.sqlStrings.SET);
        {
            Object[] keyArray = updatedKeyValuePairs.keySet().toArray();
            int32 size = ((int32)keyArray.Count);
            for (int32 i = 0; i < size; i++)
            {
                String columnName = JR.toString(keyArray[i]);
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
                    columnValue = new Replace(this.sqlStrings.CLOSE_QUOTE, this.ESCAPE_QUOTES).all(columnValue);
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
                this.logUtil.putF(JR.cat(JR.str(this.SUCCESS_SQL_STATEMENT), JR.str(sqlStatement)), this, this.METHOD_UPDATE_WHERE);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                this.logUtil.put(JR.cat(JR.str(this.FAILED_SQL_STATEMENT), JR.str(stringBuffer)), this, this.METHOD_UPDATE_WHERE, e);
            }
        }
        }
    

        public virtual void updateWhere(HashMap whereKeyValuePairs, HashMap updatedKeyValuePairs)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.UPDATE);
        stringBuffer.append_(this.getTableName());
        stringBuffer.append_(this.sqlStrings.SET);
        {
            Object[] keyArray = updatedKeyValuePairs.keySet().toArray();
            int32 size = ((int32)keyArray.Count);
            for (int32 i = 0; i < size; i++)
            {
                String columnName = JR.toString(keyArray[i]);
                stringBuffer.append_(this.commonSeps.SPACE);
                stringBuffer.append_(columnName);
                stringBuffer.append_(this.EQUAL_QUOTE);
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
                {
                    this.logUtil.putF(JR.cat(JR.str(this.COLUMN_NAME_LABEL), JR.str(columnName)), this, this.METHOD_UPDATE_WHERE);
                }
                String columnValue = ((String)(Object)(updatedKeyValuePairs.get(columnName)));
                if (columnValue == null)
                {
                    columnValue = this.stringUtil.EMPTY_STRING;
                }
                else
                {
                    columnValue = new Replace(this.sqlStrings.CLOSE_QUOTE, this.ESCAPE_QUOTES).all(columnValue);
                }
                stringBuffer.append_(this.getValue(columnValue));
                stringBuffer.append_(this.sqlStrings.CLOSE_QUOTE);
                if (i < (size - 1))
                {
                    stringBuffer.append_(this.commonSeps.COMMA);
                }
            }
            stringBuffer.append_(this.sqlStrings.WHERE);
            Set set = whereKeyValuePairs.keySet();
            Object[] keyArray2 = set.toArray();
            int32 size2 = ((int32)keyArray2.Count);
            for (int32 i = 0; i < size2; i++)
            {
                String key = ((String)(Object)(keyArray2[i]));
                String value = ((String)(Object)(whereKeyValuePairs.get(key)));
                {
                    stringBuffer.append_(key);
                    stringBuffer.append_(this.sqlStrings.EQUAL_QUOTE);
                    stringBuffer.append_(this.getValue(value));
                    stringBuffer.append_(this.sqlStrings.CLOSE_QUOTE);
                    if (i < (size2 - 1))
                    {
                        stringBuffer.append_(this.sqlStrings.AND);
                    }
                }
            }
            String sqlStatement = JR.toString(stringBuffer);
            this.executeSQLStatement(sqlStatement);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.putF(JR.cat(JR.str(this.SUCCESS_SQL_STATEMENT), JR.str(sqlStatement)), this, this.METHOD_UPDATE_WHERE);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                this.logUtil.put(JR.cat(JR.str(this.FAILED_SQL_STATEMENT), JR.str(stringBuffer)), this, this.METHOD_UPDATE_WHERE, e);
            }
            { JR.Throw(e); return; }
        }
        }
    

        public virtual void deleteWhere(String key, String value)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.DELETE);
        stringBuffer.append_(this.sqlStrings.FROM);
        stringBuffer.append_(this.getTableName());
        stringBuffer.append_(this.sqlStrings.WHERE);
        stringBuffer.append_(key);
        stringBuffer.append_(this.sqlStrings.EQUAL_QUOTE);
        stringBuffer.append_(value);
        stringBuffer.append_(this.sqlStrings.CLOSE_QUOTE);
        {
            String sqlStatement = JR.toString(stringBuffer);
            this.executeSQLStatement(sqlStatement);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.putF(JR.cat(JR.str(this.SUCCESS_SQL_STATEMENT), JR.str(sqlStatement)), this, this.METHOD_DELETE_WHERE);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                this.logUtil.put(JR.cat(JR.str(this.FAILED_SQL_STATEMENT), JR.str(JR.toString(stringBuffer))), this, this.METHOD_DELETE_WHERE, e);
            }
        }
        }
    

        public virtual void deleteWhere(HashMap keysAndValues)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.DELETE);
        stringBuffer.append_(this.sqlStrings.FROM);
        stringBuffer.append_(this.getTableName());
        stringBuffer.append_(this.sqlStrings.WHERE);
        {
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
            this.executeSQLStatement(sqlStatement);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.putF(JR.cat(JR.str(this.SUCCESS_SQL_STATEMENT), JR.str(sqlStatement)), this, this.METHOD_DELETE_WHERE);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                this.logUtil.put(JR.cat(JR.str(this.FAILED_SQL_STATEMENT), JR.str(JR.toString(stringBuffer))), this, this.METHOD_DELETE_WHERE, e);
            }
        }
        }
    

        public virtual void insert(BasicArrayList values)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.INSERT_INTO);
        stringBuffer.append_(this.getTableName());
        stringBuffer.append_(this.sqlStrings.VALUES);
        {
            for (int32 i = 0; i < (values.size() - 1); i++)
            {
                String value = this.getValue(((String)(Object)(values.get(i))));
                value = new Replace(this.sqlStrings.ESCAPE, this.sqlStrings.DOUBLE_ESCAPE).all(value);
                stringBuffer.append_(value);
                stringBuffer.append_(this.sqlStrings.SINGLE_QUOTE_COMMA_SEP);
            }
            String value = this.getValue(((String)(Object)(values.get(values.size() - 1))));
            value = new Replace(this.sqlStrings.ESCAPE, this.sqlStrings.DOUBLE_ESCAPE).all(value);
            stringBuffer.append_(value);
            stringBuffer.append_(this.INSERT_END);
            String sqlStatement = JR.toString(stringBuffer);
            this.executeSQLStatement(sqlStatement);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.putF(JR.cat(JR.str(this.SUCCESS_SQL_STATEMENT), JR.str(sqlStatement)), this, this.INSERT);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                this.logUtil.put(JR.cat(JR.str(this.FAILED_SQL_STATEMENT), JR.str(JR.toString(stringBuffer))), this, this.INSERT, e);
            }
        }
        }
    

        public virtual HashMap getRow(HashMap keysAndValues)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.SELECT_ALL_FROM);
        stringBuffer.append_(this.getTableName());
        stringBuffer.append_(this.sqlStrings.WHERE);
        {
            HashMap result = null;
            Set set = keysAndValues.keySet();
            Object[] keyArray = set.toArray();
            int32 size = ((int32)keyArray.Count);
            for (int32 index = 0; index < size; index++)
            {
                String key = ((String)(Object)(keyArray[index]));
                String value = JString.newString(((String)(Object)(keysAndValues.get(key))));
                stringBuffer.append_(key);
                stringBuffer.append_(this.sqlStrings.EQUAL_QUOTE);
                stringBuffer.append_(this.getValue(value));
                stringBuffer.append_(this.sqlStrings.CLOSE_QUOTE);
                if (index < (size - 1))
                {
                    stringBuffer.append_(this.sqlStrings.AND);
                }
            }
            String sqlStatement = JR.toString(stringBuffer);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.putF(JR.cat(JR.str(this.sqlStrings.SQL_STATEMENT_LABEL), JR.str(sqlStatement)), this, this.METHOD_GET_ROW);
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
                    this.logUtil.putF(JR.cat(JR.str(this.ROW_VALUE_LABEL), JR.str(JR.toString(result))), this, this.METHOD_GET_ROW);
                }
                return result;
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                this.logUtil.putF(this.NO_RESULTS_IN_RESULT_SET, this, this.METHOD_GET_ROW);
            }
            return null;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                this.logUtil.put(JR.cat(JR.str(this.FAILED_SQL_STATEMENT), JR.str(stringBuffer)), this, this.METHOD_GET_ROW, e);
            }
            return null;
        }
        }
    

        public virtual BasicArrayList getRows(HashMap keysAndValues)
        {
        return this.getRows(keysAndValues, StringUtil.getInstance().EMPTY_STRING);
        }
    

        public virtual BasicArrayList getRows(HashMap keysAndValues, String more)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.SELECT_ALL_FROM);
        stringBuffer.append_(this.getTableName());
        stringBuffer.append_(this.sqlStrings.WHERE);
        {
            BasicArrayList rows = new BasicArrayListD();
            Set set = keysAndValues.keySet();
            Object[] keyArray = set.toArray();
            int32 size = ((int32)keyArray.Count);
            for (int32 index = 0; index < size; index++)
            {
                String key = ((String)(Object)(keyArray[index]));
                String value = JString.newString(((String)(Object)(keysAndValues.get(key))));
                stringBuffer.append_(key);
                stringBuffer.append_(this.sqlStrings.EQUAL_QUOTE);
                stringBuffer.append_(this.getValue(value));
                stringBuffer.append_(this.sqlStrings.CLOSE_QUOTE);
                if (index < (size - 1))
                {
                    stringBuffer.append_(this.sqlStrings.AND);
                }
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.putF(JR.cat(JR.str(this.sqlStrings.SQL_STATEMENT_LABEL), JR.str(stringBuffer)), this, this.METHOD_GET_ROWS);
            }
            stringBuffer.append_(more);
            String sqlStatement = JR.toString(stringBuffer);
            ResultSet rset = this.executeSQLStatement(sqlStatement);
            ResultSetMetaData resultSetMetaData = rset.getMetaData();
            while (rset.next())
            {
                HashMap result = this.stdUtil.createHashMap();
                int32 columnCount = resultSetMetaData.getColumnCount();
                for (int32 index = 1; index <= columnCount; index++)
                {
                    String columnName = resultSetMetaData.getColumnName(index);
                    String field = rset.getString(columnName);
                    result.put(columnName, field);
                }
                String resultAsString = JR.toString(result);
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
                {
                    this.logUtil.putF(JR.cat(JR.str(this.GET_ROW), JR.str(resultAsString)), this, this.METHOD_GET_ROWS);
                }
                rows.add(result);
            }
            return rows;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                this.logUtil.put(JR.cat(JR.str(this.FAILED_SQL_STATEMENT), JR.str(stringBuffer)), this, this.METHOD_GET_ROWS, e);
            }
            return null;
        }
        }
    

        public virtual BasicArrayList getAllRows()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.SELECT_ALL_FROM);
        stringBuffer.append_(this.getTableName());
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.putF(JR.cat(JR.str(this.sqlStrings.SQL_STATEMENT_LABEL), JR.str(stringBuffer)), this, this.METHOD_GET_ALL_ROWS);
            }
            BasicArrayList rows = new BasicArrayListD();
            String sqlStatement = JR.toString(stringBuffer);
            ResultSet rset = this.executeSQLStatement(sqlStatement);
            ResultSetMetaData resultSetMetaData = rset.getMetaData();
            while (rset.next())
            {
                HashMap result = this.stdUtil.createHashMap();
                int32 columnCount = resultSetMetaData.getColumnCount();
                for (int32 index = 1; index <= columnCount; index++)
                {
                    String columnName = resultSetMetaData.getColumnName(index);
                    String field = rset.getString(columnName);
                    result.put(columnName, field);
                }
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
                {
                    this.logUtil.putF(JR.cat(JR.str(this.ROW_VALUES_LABEL), JR.str(JR.toString(result))), this, this.METHOD_GET_ALL_ROWS);
                }
                rows.add(result);
            }
            return rows;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                this.logUtil.put(JR.cat(JR.str(this.FAILED_SQL_STATEMENT), JR.str(stringBuffer)), this, this.METHOD_GET_ALL_ROWS, e);
            }
            return null;
        }
        }
    

        public virtual BasicArrayList getRowsWhereBetween(HashMap whereKeyValuePairs, String betweenColumn, String smallest, String largest)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.SELECT_ALL_FROM);
        stringBuffer.append_(this.getTableName());
        {
            BasicArrayList rows = new BasicArrayListD();
            stringBuffer.append_(this.sqlStrings.WHERE);
            Set set = whereKeyValuePairs.keySet();
            String key = null;
            String value = null;
            Object[] keyArray = set.toArray();
            int32 size = ((int32)keyArray.Count);
            for (int32 index = 0; index < size; index++)
            {
                key = ((String)(Object)(keyArray[index]));
                value = ((String)(Object)(whereKeyValuePairs.get(key)));
                stringBuffer.append_(key);
                stringBuffer.append_(this.sqlStrings.EQUAL_QUOTE);
                stringBuffer.append_(this.getValue(value));
                stringBuffer.append_(this.sqlStrings.CLOSE_QUOTE);
                stringBuffer.append_(this.sqlStrings.AND);
            }
            stringBuffer.append_(betweenColumn);
            stringBuffer.append_(this.sqlStrings.MORE_THAN_QUOTE);
            stringBuffer.append_(smallest);
            stringBuffer.append_(this.sqlStrings.CLOSE_QUOTE);
            stringBuffer.append_(this.sqlStrings.AND);
            stringBuffer.append_(betweenColumn);
            stringBuffer.append_(this.sqlStrings.LESS_THAN_QUOTE);
            stringBuffer.append_(largest);
            stringBuffer.append_(this.sqlStrings.CLOSE_QUOTE);
            String sqlStatement = JR.toString(stringBuffer);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.putF(JR.cat(JR.str(this.sqlStrings.SQL_STATEMENT_LABEL), JR.str(sqlStatement)), this, this.METHOD_GET_ROWS_WHERE_BETWEEN);
            }
            ResultSet rset = this.executeSQLStatement(sqlStatement);
            ResultSetMetaData resultSetMetaData = rset.getMetaData();
            HashMap result = null;
            BasicArrayList columnNames = null;
            int32 columnCount = 0;
            String columnName = null;
            String field = null;
            while (rset.next())
            {
                result = this.stdUtil.createHashMap();
                columnNames = new BasicArrayListD();
                columnCount = resultSetMetaData.getColumnCount();
                for (int32 index = 1; index <= columnCount; index++)
                {
                    columnName = resultSetMetaData.getColumnName(index);
                    field = rset.getString(columnName);
                    result.put(columnName, field);
                }
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
                {
                    this.logUtil.putF(JR.cat(JR.str(this.ROW_VALUE_LABEL), JR.str(JR.toString(result))), this, this.METHOD_GET_ROWS_WHERE_BETWEEN);
                }
                rows.add(result);
            }
            return rows;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                this.logUtil.put(JR.cat(JR.str(this.FAILED_SQL_STATEMENT), JR.str(stringBuffer)), this, this.METHOD_GET_ROWS_WHERE_BETWEEN, e);
            }
            return null;
        }
        }
    

        public virtual BasicArrayList getRowsWhereBetween(String betweenColumn, String smallest, String largest)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.SELECT_ALL_FROM);
        stringBuffer.append_(this.getTableName());
        {
            BasicArrayList rows = new BasicArrayListD();
            stringBuffer.append_(this.sqlStrings.WHERE);
            stringBuffer.append_(betweenColumn);
            stringBuffer.append_(this.sqlStrings.MORE_THAN_QUOTE);
            stringBuffer.append_(smallest);
            stringBuffer.append_(this.sqlStrings.CLOSE_QUOTE);
            stringBuffer.append_(this.sqlStrings.AND);
            stringBuffer.append_(betweenColumn);
            stringBuffer.append_(this.sqlStrings.LESS_THAN_QUOTE);
            stringBuffer.append_(largest);
            stringBuffer.append_(this.sqlStrings.CLOSE_QUOTE);
            String sqlStatement = JR.toString(stringBuffer);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.putF(JR.cat(JR.str(this.sqlStrings.SQL_STATEMENT_LABEL), JR.str(sqlStatement)), this, this.METHOD_GET_ROWS_WHERE_BETWEEN);
            }
            ResultSet rset = this.executeSQLStatement(sqlStatement);
            ResultSetMetaData resultSetMetaData = rset.getMetaData();
            String columnName = null;
            String field = null;
            HashMap result = null;
            BasicArrayList columnNames = null;
            int32 columnCount = 0;
            while (rset.next())
            {
                result = this.stdUtil.createHashMap();
                columnNames = new BasicArrayListD();
                columnCount = resultSetMetaData.getColumnCount();
                for (int32 index = 1; index <= columnCount; index++)
                {
                    columnName = resultSetMetaData.getColumnName(index);
                    field = rset.getString(columnName);
                    result.put(columnName, field);
                }
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
                {
                    this.logUtil.putF(JR.cat(JR.str(this.ROW_VALUE_LABEL), JR.str(JR.toString(result))), this, this.METHOD_GET_ROWS_WHERE_BETWEEN);
                }
                rows.add(result);
            }
            return rows;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                this.logUtil.put(JR.cat(JR.str(this.FAILED_SQL_STATEMENT), JR.str(stringBuffer)), this, this.METHOD_GET_ROWS_WHERE_BETWEEN, e);
            }
            return null;
        }
        }
    }
}

