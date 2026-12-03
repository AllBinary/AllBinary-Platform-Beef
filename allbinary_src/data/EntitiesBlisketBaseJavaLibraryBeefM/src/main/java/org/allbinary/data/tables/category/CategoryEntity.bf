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

    public class CategoryEntity : AbSqlBean, CategoryEntityInterface
    {
        public LogUtil logUtil;
        public String tableName;

        public void jfields_CategoryEntity()
        {
            this.logUtil = LogUtil.getInstance();
            this.tableName = "categories";
        }
    

        public this(CategoryFactoryInterface categoryFactoryInterface) : base(new InventoryDbInitInfo())
        {
            this.jfields_CategoryEntity();
        
        this.setTableName(this.tableName);
        }
    

        public this() : base(new InventoryDbInitInfo())
        {
            this.jfields_CategoryEntity();
        
        this.setTableName(this.tableName);
        }
    

        public override void insert(Category category)
        {
        {
            BasicArrayList categoryVector = category.toVector();
            BasicArrayList values = new BasicArrayListD();
            values.add(categoryVector.get(0));
            values.add(categoryVector.get(1));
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
    

        public virtual void delete_(String value)
        {
        {
            base.deleteWhere(CategoryData.getInstance().NAME, value);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete_);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.commonStrings.delete_, e);
            }
        }
        }
    

        public String createTableStatement()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append_(this.tableName);
        stringBuffer.append_(this.sqlStrings.START);
        stringBuffer.append_(CategoryData.getInstance().NAME);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(CategoryData.getInstance().LEVEL);
        stringBuffer.append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_(this.sqlStrings.PRIMARY_KEY);
        stringBuffer.append_(CategoryData.getInstance().NAME);
        stringBuffer.append_(this.sqlStrings.END);
        return JR.toString(stringBuffer);
        }
    

        public virtual String createTable()
        {
        return base.createTable(this.createTableStatement());
        }
    

        public virtual void update(HashMap updatedValues)
        {
        base.updateWhere(CategoryData.getInstance().NAME, ((String)(Object)(updatedValues.get(CategoryData.getInstance().NAME))), updatedValues);
        }
    

        public override String dropTable()
        {
        return base.dropTable();
        }
    

        public override void insert(BasicArrayList values)
        {
        base.insert(values);
        }
    }
}

