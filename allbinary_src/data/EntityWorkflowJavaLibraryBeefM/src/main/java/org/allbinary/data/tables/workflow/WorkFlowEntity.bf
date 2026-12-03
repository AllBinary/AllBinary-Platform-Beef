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

    public class WorkFlowEntity : AbSqlBean, WorkFlowEntityInterface
    {
        public LogUtil logUtil;
        public AbeClientInformationInterface abeClientInformation;
        public String tableName;
        public String METHOD_GET;
        public String METHOD_UPDATE;

        public void jfields_WorkFlowEntity()
        {
            this.logUtil = LogUtil.getInstance();
            this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance();
            this.tableName = "workflows";
            this.METHOD_GET = "get()";
            this.METHOD_UPDATE = "update";
        }
    

        public this() : base(new UserDbInitInfo())
        {
            this.jfields_WorkFlowEntity();
        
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
    

        public virtual void delete_(String name, String storeName)
        {
        {
            HashMap keysAndValues = StdUtil.getInstance().createHashMap();
            keysAndValues.put(WorkFlowData.getInstance().NAME, name);
            keysAndValues.put(StoreFrontData.getInstance().NAME, storeName);
            base.deleteWhere(keysAndValues);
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
    

        public virtual WorkFlowInterface get(String name, String storeName)
        {
        {
            HashMap keysAndValues = StdUtil.getInstance().createHashMap();
            keysAndValues.put(WorkFlowData.getInstance().NAME, name);
            keysAndValues.put(StoreFrontData.getInstance().NAME, storeName);
            HashMap hashMap = base.getRow(keysAndValues);
            return ((WorkFlowInterface)(Object)(DbWorkFlowFactory.getInstance().getInstance(this.abeClientInformation, hashMap)));
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.METHOD_GET, e);
            }
            { JR.Throw(e); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.METHOD_GET, e);
            }
            { JR.Throw(e); return default; }
        }
        }
    

        public virtual BasicArrayList get(String storeName)
        {
        {
            BasicArrayList workFlowsVector = new BasicArrayListD();
            HashMap keysAndValues = StdUtil.getInstance().createHashMap();
            keysAndValues.put(StoreFrontData.getInstance().NAME, storeName);
            BasicArrayList hashMapVector = base.getRows(keysAndValues);
            int32 size = hashMapVector.size();
            for (int32 i = 0; i < size; i++)
            {
                HashMap workFlowHashMap = ((HashMap)(Object)(hashMapVector.get(i)));
                if (workFlowHashMap != null)
                {
                    workFlowsVector.add(DbWorkFlowFactory.getInstance().getInstance(this.abeClientInformation, workFlowHashMap));
                }
            }
            return workFlowsVector;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.METHOD_GET, e);
            }
            return null;
        }
        }
    

        public virtual void update(HashMap updatedValues)
        {
        {
            HashMap wherekeysAndValues = StdUtil.getInstance().createHashMap();
            wherekeysAndValues.put(WorkFlowData.getInstance().NAME, ((String)(Object)(updatedValues.get(WorkFlowData.getInstance().NAME))));
            wherekeysAndValues.put(StoreFrontData.getInstance().NAME, ((String)(Object)(updatedValues.get(StoreFrontData.getInstance().NAME))));
            base.updateWhere(wherekeysAndValues, updatedValues);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.METHOD_UPDATE, e);
            }
        }
        }
    

        public String createTableStatement()
        {
        WorkFlowData workFlowData = WorkFlowData.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.CREATE_TABLE).append_(this.tableName).append_(this.sqlStrings.START).append_(workFlowData.NAME).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(StoreFrontData.getInstance().NAME).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(DynamicObjectData.NAME).append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_(workFlowData.DATA).append_(this.sqlTypeStrings.BLOB_NOT_NULL).append_(EntryData.getInstance().TIMECREATED).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(EntryData.getInstance().LASTMODIFIED).append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_(this.sqlStrings.PRIMARY_KEY).append_(workFlowData.NAME).append_(this.sqlStrings.END);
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

