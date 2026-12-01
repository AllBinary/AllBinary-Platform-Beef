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
        public String TABLE_LABEL;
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
            this.TABLE_LABEL = "Table: ";
            this.stringUtil = StringUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.commonSeps = CommonSeps.getInstance();
            this.sqlStrings = SqlStrings.getInstance();
        }
    

        public static AbSqlTableUtil getInstance()
        {
        return AbSqlTableUtil.instance;
        }
    

        public virtual String backupTable(AbSqlTable abSqlTable)
        {
        String tableName = abSqlTable.getTableName();
        return JR.cat(JR.cat(JR.str(this.TABLE_LABEL), JR.str(tableName)), " Backup Failed");
        }
    

        public virtual String restoreTable(AbSqlTable abSqlTable, Portion portion)
        {
        String tableName = abSqlTable.getTableName();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.TABLE_LABEL);
        stringBuffer.append_(tableName);
        stringBuffer.append_(" Restoration Failed");
        return JR.toString(stringBuffer);
        }
    }
}

