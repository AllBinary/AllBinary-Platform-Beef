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

    public class TransformInfoEntity : AbSqlBean, TransformInfoEntityInterface
    {
        public LogUtil logUtil;
        public String tableName;
        public AbeClientInformationInterface abeClientInformation;
        public TransformInfoFactoryInterface transformInfoFactoryInterface;
        public TransformInfoObjectConfigAndManipulatorFactoryBase transformInfoObjectConfigAndManipulatorFactoryInterface;
        public TransformInfoObjectConfigGeneratorFactoryInterface transformInfoObjectConfigGeneratorFactoryInterface;

        public void jfields_TransformInfoEntity()
        {
            this.logUtil = LogUtil.getInstance();
            this.tableName = "transforminfo";
            this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance();
        }
    

        public this(TransformInfoObjectConfigGeneratorFactoryInterface transformInfoObjectConfigGeneratorFactoryInterface, TransformInfoObjectConfigAndManipulatorFactoryBase transformInfoObjectConfigAndManipulatorFactoryInterface, TransformInfoFactoryInterface transformInfoFactoryInterface) : base(new UserDbInitInfo())
        {
            this.jfields_TransformInfoEntity();
        
        this.setTableName(this.tableName);
        this.transformInfoObjectConfigGeneratorFactoryInterface = transformInfoObjectConfigGeneratorFactoryInterface;
        this.transformInfoObjectConfigAndManipulatorFactoryInterface = transformInfoObjectConfigAndManipulatorFactoryInterface;
        this.transformInfoFactoryInterface = transformInfoFactoryInterface;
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
    

        public virtual void delete_(String value)
        {
        {
            base.deleteWhere(TransformInfoData.getInstance().NAME, value);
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
    

        public virtual TransformInfoInterface get(String name, HashMap propertiesHashMap, PageContext pageContext)
        {
        TransformInfoData transformInfoData = TransformInfoData.getInstance();
        HashMap keysAndValues = StdUtil.getInstance().createHashMap();
        keysAndValues.put(transformInfoData.NAME, name);
        HashMap hashMap = base.getRow(keysAndValues);
        if (hashMap != null)
        {
            Object anyType = hashMap.get(transformInfoData.OBJECTCONFIG);
            if (anyType != null)
            {
                String string_ = ((String)(Object)(anyType));
                hashMap.put(transformInfoData.OBJECTCONFIG, JString.newString(Encoder.decode(string_)));
            }
            Object objectData = hashMap.get(transformInfoData.DATA);
            if (objectData != null)
            {
                String string_ = ((String)(Object)(objectData));
                hashMap.put(transformInfoData.DATA, JString.newString(Encoder.decode(string_)));
            }
            return this.transformInfoFactoryInterface.getInstance(hashMap, propertiesHashMap, pageContext);
        }
        else
        {
            return null;
        }
        }
    

        public virtual BasicArrayList getObjectConfigs(String storeName)
        {
        BasicArrayList objectConfigVector = new BasicArrayListD();
        BasicArrayList objectConfigColumnVector = this.getColumnWhere(TransformInfoData.getInstance().OBJECTCONFIG, StoreFrontData.getInstance().NAME, storeName);
        int32 size = objectConfigColumnVector.size();
        for (int32 i = 0; i < size; i++)
        {
            String objectConfigString = ((String)(Object)(objectConfigColumnVector.get(i)));
            objectConfigString = JString.newString(Encoder.decode(objectConfigString));
            objectConfigVector.add(this.transformInfoObjectConfigAndManipulatorFactoryInterface.getInstance(this.abeClientInformation, ((TransformInfoInterface)(Object)(this)), DomDocumentHelper.create(objectConfigString)));
        }
        return objectConfigVector;
        }
    

        public virtual BasicArrayList getNames(String storeName)
        {
        BasicArrayList viewNameVector = new BasicArrayListD();
        BasicArrayList columnVector = this.getColumnWhere(TransformInfoData.getInstance().NAME, StoreFrontData.getInstance().NAME, storeName);
        int32 size = columnVector.size();
        for (int32 i = 0; i < size; i++)
        {
            String viewNameString = ((String)(Object)(columnVector.get(i)));
            viewNameVector.add(viewNameString);
        }
        return viewNameVector;
        }
    

        public String createTableStatement()
        {
        TransformInfoData transformInfoData = TransformInfoData.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append_(this.tableName);
        stringBuffer.append_(this.sqlStrings.START);
        stringBuffer.append_(transformInfoData.NAME);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(StoreFrontData.getInstance().NAME);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(transformInfoData.OBJECTFILENAME);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(transformInfoData.OBJECT);
        stringBuffer.append_(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_(transformInfoData.OBJECTCONFIGFILENAME);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(transformInfoData.OBJECTCONFIG);
        stringBuffer.append_(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_(transformInfoData.TEMPLATEFILENAME);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(transformInfoData.TEMPLATE);
        stringBuffer.append_(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_(transformInfoData.DATAFILENAME);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(transformInfoData.DATA);
        stringBuffer.append_(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_(EntryData.getInstance().LASTMODIFIED);
        stringBuffer.append_(EntryData.getInstance().TIMECREATED);
        stringBuffer.append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_(this.sqlStrings.PRIMARY_KEY);
        stringBuffer.append_(transformInfoData.NAME);
        stringBuffer.append_(this.sqlStrings.END);
        return JR.toString(stringBuffer);
        }
    

        public virtual String createTable()
        {
        return base.createTable(this.createTableStatement());
        }
    

        public virtual void update(HashMap updatedValues)
        {
        base.updateWhere(TransformInfoData.getInstance().NAME, ((String)(Object)(updatedValues.get(TransformInfoData.getInstance().NAME))), updatedValues);
        }
    

        public override String dropTable()
        {
        return base.dropTable();
        }
    }
}

