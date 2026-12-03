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

    public class StaticPagesEntity : AbSqlBean, StaticPagesEntityInterface
    {
        public LogUtil logUtil;
        public BasicItemData basicItemData;
        public String TABLENAME;

        public void jfields_StaticPagesEntity()
        {
            this.logUtil = LogUtil.getInstance();
            this.basicItemData = BasicItemData.getInstance();
            this.TABLENAME = "staticpages";
        }
    

        public this() : base(new StaticPagesDbInitInfo())
        {
            this.jfields_StaticPagesEntity();
        
        this.setTableName(this.TABLENAME);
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
    

        public virtual String getFile(String store, String keywords)
        {
        HashMap whereHashMap = StdUtil.getInstance().createHashMap();
        whereHashMap.put(StoreFrontData.getInstance().NAME, store);
        whereHashMap.put(this.basicItemData.KEYWORDS, keywords);
        String file = base.getField(whereHashMap, SearchData.PAGE);
        return file;
        }
    

        public virtual void delete_(String keywords)
        {
        base.deleteWhere(this.basicItemData.KEYWORDS, keywords);
        }
    

        public override String dropTable()
        {
        String returnStr = base.dropTable();
        return returnStr;
        }
    

        public virtual void update(HashMap updatedValues)
        {
        base.updateWhere(this.basicItemData.KEYWORDS, ((String)(Object)(updatedValues.get(this.basicItemData.KEYWORDS))), updatedValues);
        }
    

        public String createTableStatement()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.CREATE_TABLE).append_(this.TABLENAME).append_(this.sqlStrings.START).append_(StoreFrontData.getInstance().NAME).append_(this.sqlTypeStrings.SIXTY_CHAR_COLUMN_NOT_NULL).append_(this.basicItemData.KEYWORDS).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(SearchData.PAGE).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(this.sqlStrings.PRIMARY_KEY).append_(StoreFrontData.getInstance().NAME).append_(CommonSeps.getInstance().COMMA_SEP).append_(this.basicItemData.KEYWORDS).append_(this.sqlStrings.END);
        return JR.toString(stringBuffer);
        }
    

        public virtual String createTable()
        {
        return base.createTable(this.createTableStatement());
        }
    }
}

