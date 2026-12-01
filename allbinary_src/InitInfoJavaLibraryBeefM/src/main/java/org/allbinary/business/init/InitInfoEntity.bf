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

    public class InitInfoEntity : InitSql
    {
        public String NAME;
        public String NOTHING;
        public String tableName;
        public String tableData;
        public String NOT_IN_DB;
        public String METHOD_GET;
        public String METHOD_IS;
        public String METHOD_ADD;
        public String CREATED_SUCCESS;
        public String FAILED_TO_CREATE;

        public void jfields_InitInfoEntity()
        {
            this.NAME = "InitInfoEntity";
            this.NOTHING = "NOTHING";
            this.tableName = "initdata";
            this.NOT_IN_DB = "Not In DB";
            this.METHOD_GET = "get()";
            this.METHOD_IS = "is()";
            this.METHOD_ADD = "add()";
            this.CREATED_SUCCESS = " Created Successfully";
            this.FAILED_TO_CREATE = "Failed to create ";
        }
    

        public this() : base(new UserDbInitInfo())
        {
            this.jfields_InitInfoEntity();
        
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append_(this.tableName);
        stringBuffer.append_(this.sqlStrings.START);
        stringBuffer.append_(this.NOTHING);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(InitInfo.getInstance().TESTING);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(InitInfo.getInstance().TESTHTMLPATH);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(InitInfo.getInstance().MAINPATH);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.sqlStrings.PRIMARY_KEY);
        stringBuffer.append_(this.NOTHING);
        stringBuffer.append_(this.sqlStrings.END);
        this.tableData = JR.toString(stringBuffer);
        this.setTable(this.tableName);
        }
    

        public virtual bool get()
        {
        {
            HashMap keyAndValue = StdUtil.getInstance().createHashMap();
            keyAndValue.put(this.NOTHING, this.NOTHING);
            HashMap hashMap = this.getRow(keyAndValue);
            if (hashMap != null)
            {
                InitInfo.getInstance().set(hashMap);
                return true;
            }
            else
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADER))
                {
                    PreLogUtil.put(this.NOT_IN_DB, this.NAME, this.METHOD_GET);
                }
                return false;
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR))
            {
                PreLogUtil.putOE(this.commonStrings.EXCEPTION, this.NAME, this.METHOD_GET, e);
            }
            return false;
        }
        }
    

        public virtual bool is_()
        {
        {
            HashMap keyAndValue = StdUtil.getInstance().createHashMap();
            keyAndValue.put(this.NOTHING, this.NOTHING);
            HashMap hashMap = this.getRow(keyAndValue);
            if (hashMap != null)
            {
                return true;
            }
            else
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADER))
                {
                    PreLogUtil.put(this.NOT_IN_DB, this.NAME, this.METHOD_IS);
                }
                return false;
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR))
            {
                PreLogUtil.putOE(this.commonStrings.EXCEPTION, this.NAME, this.METHOD_IS, e);
            }
            return false;
        }
        }
    

        public virtual void update()
        {
        this.updateWhere(this.NOTHING, this.NOTHING, InitInfo.getInstance().toHashMap());
        }
    

        public virtual void add()
        {
        {
            BasicArrayList values = new BasicArrayListD();
            values.add(this.NOTHING);
            values.add(InitInfo.getInstance().getTesting());
            values.add(InitInfo.getInstance().getTestHtmlPath());
            values.add(InitInfo.getInstance().getMainPath());
            this.insert(values);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR))
            {
                PreLogUtil.putOE(this.commonStrings.EXCEPTION, this.NAME, this.METHOD_ADD, e);
            }
        }
        }
    

        public virtual String createTable()
        {
        if (base.createTable(this.tableData))
        {
            return JR.cat(JR.str(this.tableName), JR.str(this.CREATED_SUCCESS));
        }
        else
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(this.FAILED_TO_CREATE);
            stringBuffer.append_(this.tableData);
            stringBuffer.append_(AbPathData.getInstance().EXTENSION_SEP);
            return JR.toString(stringBuffer);
        }
        }
    }
}

