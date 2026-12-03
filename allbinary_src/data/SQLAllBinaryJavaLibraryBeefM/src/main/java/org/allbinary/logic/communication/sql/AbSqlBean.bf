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

    public class AbSqlBean : AbSqlRow
    {
        public LogUtil logUtil;
        public String METHOD_GET_FIELD;
        public String METHOD_IS_SUBSET_OF_ENTRY;

        public void jfields_AbSqlBean()
        {
            this.logUtil = LogUtil.getInstance();
            this.METHOD_GET_FIELD = "getField";
            this.METHOD_IS_SUBSET_OF_ENTRY = "isSubsetOfEntry";
        }
    

        public this(DbConnectionInfo databaseConnectionInfoInterface) : base(databaseConnectionInfoInterface)
        {
            this.jfields_AbSqlBean();
        
        }
    

        public virtual String getField(String key, String value, String requestedField)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.SELECT);
        stringBuffer.append_(requestedField);
        stringBuffer.append_(this.sqlStrings.FROM);
        stringBuffer.append_(this.getTableName());
        stringBuffer.append_(this.sqlStrings.WHERE);
        stringBuffer.append_(key);
        stringBuffer.append_(this.sqlStrings.EQUAL_QUOTE);
        stringBuffer.append_(value);
        stringBuffer.append_(this.sqlStrings.CLOSE_QUOTE);
        String sqlStatement = JR.toString(stringBuffer);
        {
            String field = this.stringUtil.EMPTY_STRING;
            ResultSet rset = this.executeSQLStatement(sqlStatement);
            while (rset.next())
            {
                field = rset.getString(requestedField);
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
                {
                    stringBuffer.delete_(0, stringBuffer.length());
                    stringBuffer.append_(this.sqlStrings.SQL_STATEMENT_LABEL);
                    stringBuffer.append_(sqlStatement);
                    stringBuffer.append_(this.sqlStrings.FIELD_VALUE);
                    stringBuffer.append_(field);
                    this.logUtil.putF(JR.toString(stringBuffer), this, this.METHOD_GET_FIELD);
                }
                return field;
            }
            return null;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                this.logUtil.put(JR.cat(JR.str(this.FAILED_SQL_STATEMENT), JR.str(sqlStatement)), this, this.METHOD_GET_FIELD, e);
            }
            return JR.cat(JR.str(this.FAILED_SQL_STATEMENT), JR.str(sqlStatement));
        }
        }
    

        public virtual String getField(HashMap keysAndValues, String requestedField)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.SELECT);
        stringBuffer.append_(requestedField);
        stringBuffer.append_(this.sqlStrings.FROM);
        stringBuffer.append_(this.getTableName());
        stringBuffer.append_(this.sqlStrings.WHERE);
        {
            String field = this.stringUtil.EMPTY_STRING;
            Set set = keysAndValues.keySet();
            Object[] keyArray = set.toArray();
            int32 size = ((int32)keyArray.Count);
            String key = null;
            String value = null;
            for (int32 i = 0; i < size; i++)
            {
                key = ((String)(Object)(keyArray[i]));
                value = JString.newString(((String)(Object)(keysAndValues.get(key))));
                stringBuffer.append_(key);
                stringBuffer.append_(this.sqlStrings.EQUAL_QUOTE);
                stringBuffer.append_(value);
                stringBuffer.append_(this.sqlStrings.CLOSE_QUOTE);
                if (i < (size - 1))
                {
                    stringBuffer.append_(this.sqlStrings.AND);
                }
            }
            String sqlStatement = JR.toString(stringBuffer);
            ResultSet rset = this.executeSQLStatement(sqlStatement);
            while (rset.next())
            {
                field = rset.getString(requestedField);
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
                {
                    stringBuffer.delete_(0, stringBuffer.length());
                    stringBuffer.append_(this.sqlStrings.SQL_STATEMENT_LABEL);
                    stringBuffer.append_(sqlStatement);
                    stringBuffer.append_(this.sqlStrings.FIELD_VALUE);
                    stringBuffer.append_(field);
                    this.logUtil.putF(JR.toString(stringBuffer), this, this.METHOD_GET_FIELD);
                }
                return field;
            }
            return null;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String sqlStatement = JR.toString(stringBuffer);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                this.logUtil.put(JR.cat(JR.str(this.FAILED_SQL_STATEMENT), JR.str(sqlStatement)), this, this.METHOD_GET_FIELD, e);
            }
            return JR.cat(JR.str(this.FAILED_SQL_STATEMENT), JR.str(sqlStatement));
        }
        }
    

        public virtual String isSubsetOfEntry(String key, String value, HashMap columnsAndValues)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.SELECT);
        {
            Object[] keyArray = columnsAndValues.keySet().toArray();
            int32 size = ((int32)keyArray.Count);
            stringBuffer.append_(this.commonSeps.SPACE);
            stringBuffer.append_(key);
            for (int32 i = 0; i < size; i++)
            {
                stringBuffer.append_(this.commonSeps.SPACE);
                stringBuffer.append_(JR.toString(keyArray[i]));
            }
            stringBuffer.append_(this.sqlStrings.FROM);
            stringBuffer.append_(this.getTableName());
            stringBuffer.append_(this.sqlStrings.WHERE);
            stringBuffer.append_(key);
            stringBuffer.append_(this.sqlStrings.EQUAL_QUOTE);
            stringBuffer.append_(value);
            stringBuffer.append_(this.sqlStrings.CLOSE_QUOTE);
            String sqlStatement = JR.toString(stringBuffer);
            ResultSet rset = this.executeSQLStatement(sqlStatement);
            String columnName = null;
            String field = null;
            while (rset.next())
            {
                Object[] keyArray2 = columnsAndValues.keySet().toArray();
                int32 size2 = ((int32)keyArray2.Count);
                for (int32 i = 0; i < size2; i++)
                {
                    columnName = JR.toString(keyArray2[i]);
                    field = JR.toString(rset.getObject(columnName));
                    if (JString.compareTo(field, ((String)(Object)(columnsAndValues.get(columnName)))) != 0)
                    {
                        return GLOBALS2.NOTASUBSET;
                    }
                }
            }
            if (rset.getRow() != 1)
            {
                return GLOBALS2.NOTASUBSET;
            }
            else
            {
                return GLOBALS2.ISASUBSET;
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String sqlStatement = JR.toString(stringBuffer);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                this.logUtil.put(JR.cat(JR.str(this.FAILED_SQL_STATEMENT), JR.str(sqlStatement)), this, this.METHOD_IS_SUBSET_OF_ENTRY, e);
            }
            return JR.cat(JR.str(this.FAILED_SQL_STATEMENT), JR.str(sqlStatement));
        }
        }
    }
}

