// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2002 AllBinary 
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

    public class IdGeneratorEntity : AbSqlBean, IdGeneratorEntityInterface
    {
        public LogUtil logUtil;
        public String tableName;
        public String tableData;
        public String NAME;
        public String VALUE;

        public void jfields_IdGeneratorEntity()
        {
            this.logUtil = LogUtil.getInstance();
            this.tableName = "idgenerator";
            this.NAME = "NAME";
            this.VALUE = "VALUE";
        }
    

        public this() : base(new UserDbInitInfo())
        {
            this.jfields_IdGeneratorEntity();
        
        this.tableData = JR.toString(new StringMaker().append_(this.sqlStrings.CREATE_TABLE).append_(this.tableName).append_(this.sqlStrings.START).append_(this.NAME).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(this.VALUE).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(this.sqlStrings.PRIMARY_KEY).append_(this.NAME).append_(this.sqlStrings.END));
        base.setTableName(this.tableName);
        }
    

        public virtual Object get(String name)
        {
        HashMap keysAndValues = StdUtil.getInstance().createHashMap();
        keysAndValues.put(this.NAME, name);
        HashMap hashMap = base.getRow(keysAndValues);
        if (JString.compareTo((((String)(Object)(hashMap.get(this.NAME)))), name) != 0)
        {
            { JR.Throw(new JException("results do not match")); return default; }
        }
        String value = ((String)(Object)(hashMap.get(this.VALUE)));
        return JLong.parseLong(value);
        }
    

        public override void insert(BasicArrayList values)
        {
        {
            base.insert(values);
            this.logUtil.putF(this.commonStrings.SUCCESS, this, this.INSERT);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.FAILURE, this, this.INSERT, e);
        }
        }
    

        public virtual void delete_(String value)
        {
        {
            base.deleteWhere(this.NAME, value);
            this.logUtil.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete_);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.FAILURE, this, this.commonStrings.delete_, e);
        }
        }
    

        public virtual void update(String name, Object value)
        {
        HashMap map = StdUtil.getInstance().createHashMap();
        map.put(this.NAME, name);
        map.put(this.VALUE, JR.toString(value));
        this.update(map);
        }
    

        public virtual void update(HashMap hashMap)
        {
        base.updateWhere(this.NAME, ((String)(Object)(hashMap.get(this.NAME))), hashMap);
        }
    

        public virtual String createTable()
        {
        String returnStr = base.createTable(this.tableData);
        return returnStr;
        }
    

        public override String dropTable()
        {
        return base.dropTable();
        }
    

        public override void deleteWhere(String key, String value)
        {
        base.deleteWhere(key, value);
        }
    }
}

