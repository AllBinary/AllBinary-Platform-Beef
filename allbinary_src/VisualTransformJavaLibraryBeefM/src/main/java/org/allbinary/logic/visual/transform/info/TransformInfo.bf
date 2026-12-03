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

    public class TransformInfo : TransformInfoInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public AbeClientInformationInterface abeClientInformation;
        public bool isChild;
        public String name;
        public String storeName;
        public String objectFileName;
        public Object anyType;
        public String objectConfigFileName;
        public TransformInfoObjectConfigInterface objectConfigInterface;
        public String template;
        public String templateFileName;
        public String dataFileName;
        public String data;

        public void jfields_TransformInfo()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance();
            this.isChild = false;
            this.data = StringUtil.getInstance().EMPTY_STRING;
        }
    

        public this()
        {
            this.jfields_TransformInfo();
        }
    

        public this(String name)
        {
            this.jfields_TransformInfo();
        this.setName(name);
        }
    

        public this(String name, String objectFileName, String objectConfigFileName, String templateFileName, String dataFileName)
        {
            this.jfields_TransformInfo();
        this.setName(name);
        this.setObjectFile(objectFileName);
        this.setObjectConfigFile(objectConfigFileName);
        this.setTemplateFile(templateFileName);
        this.setDataFile(dataFileName);
        }
    

        public virtual void override_(HashMap hashMap)
        {
        TransformInfoData transformInfoData = TransformInfoData.getInstance();
        StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
        String aName = ((String)(Object)(hashMap.get(transformInfoData.NAME)));
        if (!(stringValidationUtil.isEmpty(aName)))
        {
            this.name = aName;
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("TransformInfo properties overridden for: ");
            stringBuffer.append_(this.getName());
            stringBuffer.append_("\n properties: ");
            stringBuffer.append_(JR.toString(hashMap));
            this.logUtil.putF(JR.toString(stringBuffer), this, "override(HashMap hashMap)");
        }
        String aStoreName = ((String)(Object)(hashMap.get(StoreFrontData.getInstance().NAME)));
        if (!(stringValidationUtil.isEmpty(aStoreName)))
        {
            this.storeName = aStoreName;
        }
        String aObjectFileName = ((String)(Object)(hashMap.get(transformInfoData.OBJECTFILENAME)));
        if (!(stringValidationUtil.isEmpty(aObjectFileName)))
        {
            this.objectFileName = aObjectFileName;
        }
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(URLGLOBALS.getMainPath());
        stringBuffer.append_(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH);
        stringBuffer.append_(this.storeName);
        stringBuffer.append_(AbPathData.getInstance().SEPARATOR);
        AbPath fileAbPath = new AbPath(JR.toString(stringBuffer), StringUtil.getInstance().EMPTY_STRING);
        String aObject = ((String)(Object)(hashMap.get(transformInfoData.OBJECT)));
        if (!(stringValidationUtil.isEmpty(aObject)))
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("TransformInfo override view Object for: ", JR.str(this.getName())), this, "override(HashMap hashMap)");
            }
            String fileDataString = new CryptFileReader(TransformInfoObjectData.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectData.getInstance().ENCRYPTED_EXTENSION).get(new AbPath(JR.toString(fileAbPath), aObject));
            if (fileDataString != null)
            {
                this.anyType = fileDataString;
            }
        }
        if (!(stringValidationUtil.isEmpty(((String)(Object)(hashMap.get(transformInfoData.OBJECTCONFIG))))))
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("TransformInfo override ObjectConfig for: ", JR.str(this.getName())), this, "override(HashMap hashMap)");
            }
            this.setObjectConfig(((String)(Object)(hashMap.get(transformInfoData.OBJECTCONFIG))));
        }
        String objectConfigFileName = ((String)(Object)(hashMap.get(transformInfoData.OBJECTCONFIGFILENAME)));
        if (!(stringValidationUtil.isEmpty(objectConfigFileName)))
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("TransformInfo override ObjectConfig File for: ", JR.str(this.getName())), this, "override(HashMap hashMap)");
            }
            this.setObjectConfigFile(objectConfigFileName);
        }
        String type = ((String)(Object)(hashMap.get(OutputTypeData.getInstance().NAME)));
        if (!(stringValidationUtil.isEmpty(type)))
        {
            if (this.getObjectConfigInterface() == null)
            {
                this.setObjectConfigInterface(new TransformInfoObjectConfig(this));
            }
            this.getObjectConfigInterface().setOutputTypeName(type);
        }
        String aTemplateFileName = ((String)(Object)(hashMap.get(transformInfoData.TEMPLATEFILENAME)));
        if (!(stringValidationUtil.isEmpty(aTemplateFileName)))
        {
            this.templateFileName = aTemplateFileName;
        }
        String aTemplate = ((String)(Object)(hashMap.get(transformInfoData.TEMPLATE)));
        if (!(stringValidationUtil.isEmpty(aTemplate)))
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("TransformInfo override Template for: ", JR.str(this.getName())), this, "override(HashMap hashMap)");
            }
            String fileDataString = new CryptFileReader(TransformInfoTemplateData.getInstance().UNCRYPTED_EXTENSION, TransformInfoTemplateData.getInstance().ENCRYPTED_EXTENSION).get(new AbPath(JR.toString(fileAbPath), aTemplate));
            if (!(stringValidationUtil.isEmpty(fileDataString)))
            {
                this.template = fileDataString;
            }
        }
        String aDataFileName = ((String)(Object)(hashMap.get(transformInfoData.DATAFILENAME)));
        if (!(stringValidationUtil.isEmpty(aDataFileName)))
        {
            this.dataFileName = aDataFileName;
        }
        String aData = ((String)(Object)(hashMap.get(transformInfoData.DATA)));
        if (!(stringValidationUtil.isEmpty(aData)))
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("TransformInfo override Data for: ", JR.str(this.getName())), this, "override(HashMap hashMap)");
            }
            String fileDataString = new CryptFileReader(TransformInfoDataData.getInstance().UNCRYPTED_EXTENSION, TransformInfoDataData.getInstance().ENCRYPTED_EXTENSION).get(new AbPath(JR.toString(fileAbPath), aData));
            if (!(stringValidationUtil.isEmpty(fileDataString)))
            {
                this.data = fileDataString;
            }
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            stringBuffer = new StringMaker();
            stringBuffer.append_("Name: ");
            stringBuffer.append_(aName);
            stringBuffer.append_("\nTemp Object File: ");
            stringBuffer.append_(aObject);
            stringBuffer.append_("\nTemp Object Config File: ");
            stringBuffer.append_(JR.toString(this.getObjectConfigFilePath()));
            stringBuffer.append_("\nTemp Template File: ");
            stringBuffer.append_(aTemplate);
            stringBuffer.append_("\nTemp Data File: ");
            stringBuffer.append_(aData);
            stringBuffer.append_("\nStore Name: ");
            stringBuffer.append_(aStoreName);
            stringBuffer.append_("\nObjectFile: ");
            stringBuffer.append_(this.getObjectFile());
            stringBuffer.append_("->TransformInfo");
            this.logUtil.putF(JR.toString(stringBuffer), this, "TransformInfoInterface(HashMap)");
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY))
        {
            this.logUtil.putF(this.log(), this, "override");
        }
        }
    

        public virtual String log()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("Name: ");
        stringBuffer.append_(this.name);
        stringBuffer.append_("\nObject File: ");
        stringBuffer.append_(this.objectFileName);
        stringBuffer.append_("\nObject Config File Path: ");
        stringBuffer.append_(this.getObjectConfigFile());
        stringBuffer.append_("\nTemplate File: ");
        stringBuffer.append_(this.templateFileName);
        stringBuffer.append_("\nData File: ");
        stringBuffer.append_(this.dataFileName);
        stringBuffer.append_("\nStore Name: ");
        stringBuffer.append_(this.storeName);
        stringBuffer.append_(CommonSeps.getInstance().NEW_LINE);
        stringBuffer.append_(this.getObjectFile());
        stringBuffer.append_("->TransformInfo");
        stringBuffer.append_("TransformInfoInterface(HashMap)");
        return JR.toString(stringBuffer);
        }
    

        public virtual void setName(String value)
        {
        this.name = value;
        }
    

        public virtual void setStoreName(String value)
        {
        this.storeName = value;
        }
    

        public virtual String getStoreName()
        {
        return this.storeName;
        }
    

        public virtual void setObject(Object anyType)
        {
        this.anyType = anyType;
        }
    

        public virtual void setObjectFile(String value)
        {
        this.objectFileName = value;
        }
    

        public virtual void setTemplate(String value)
        {
        this.template = value;
        }
    

        public virtual void setTemplateFile(String value)
        {
        this.templateFileName = value;
        }
    

        public virtual void setObjectConfigFileName(String value)
        {
        this.objectConfigFileName = value;
        }
    

        public virtual void setObjectConfigFile(String value)
        {
        this.objectConfigFileName = value;
        this.setObjectConfigInterface(TransformInfoObjectConfigAndManipulatorFactory.getInstance().getInstance(this.abeClientInformation, this, this.getObjectConfigFilePath()));
        }
    

        public virtual void setObjectConfig(String value)
        {
        Document document = DomDocumentHelper.create(value);
        this.setObjectConfigInterface(TransformInfoObjectConfigAndManipulatorFactory.getInstance().getInstance(this.abeClientInformation, this, document));
        }
    

        public virtual void setDataFile(String value)
        {
        this.dataFileName = value;
        }
    

        public virtual void setData(String value)
        {
        this.data = value;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual Object getObject()
        {
        return this.anyType;
        }
    

        public virtual String getObjectFile()
        {
        return this.objectFileName;
        }
    

        public virtual String getTemplate()
        {
        return this.template;
        }
    

        public virtual String getTemplateFile()
        {
        return this.templateFileName;
        }
    

        public virtual AbPath getTemplateFilePath()
        {
        return new AbFilePath(this.getTemplateFile());
        }
    

        public virtual AbPath getObjectConfigFilePath()
        {
        return new AbFilePath(this.getObjectConfigFile());
        }
    

        public virtual AbPath getDataFilePath()
        {
        return new AbFilePath(this.getDataFile());
        }
    

        public virtual String getObjectConfigFile()
        {
        return this.objectConfigFileName;
        }
    

        public String getData()
        {
        StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
        String dataFileString = this.getDataFile();
        if (!(stringValidationUtil.isEmpty(dataFileString)))
        {
            {
                String fileData = new CryptFileReader(TransformInfoDataData.getInstance().UNCRYPTED_EXTENSION, TransformInfoDataData.getInstance().ENCRYPTED_EXTENSION).get(this.getDataFilePath());
                if (!(stringValidationUtil.isEmpty(this.data)))
                {
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                    {
                        this.logUtil.putF(JR.cat("Data File overriding existing data: ", JR.str(this.getDataFilePath())), this, "getData()");
                    }
                }
                this.data = fileData;
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
                {
                    this.logUtil.put(JR.cat("Could Not Load Data from: ", JR.str(this.getDataFile())), this, "getData()", e);
                }
            }
        }
        {
            if (!(stringValidationUtil.isEmpty(this.data)))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
                {
                    this.logUtil.putF(JR.cat("Data: ", JR.str(XmlDocumentHelper.toString(DomDocumentHelper.create(this.data)))), this, "getData()");
                }
            }
            else
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
                {
                    StringMaker stringBuffer = new StringMaker();
                    stringBuffer.append_("Name: ");
                    stringBuffer.append_(this.name);
                    stringBuffer.append_("\nEmpty Data For: ");
                    stringBuffer.append_(dataFileString);
                    stringBuffer.append_("\nPath: ");
                    stringBuffer.append_(this.getDataFilePath().toFileSystemString());
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
                    {
                        this.logUtil.putF(JR.toString(stringBuffer), this, "getData()");
                    }
                }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put(JR.cat("Could Not Preview Data: ", JR.str(this.data)), this, "getData()", e);
            }
        }
        return this.data;
        }
    

        public virtual Document getDataDocument()
        {
        String localData = this.getData();
        StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
        if (stringValidationUtil.isEmpty(localData))
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.putF("No Data So Creating New Document", this, "getDataDocument()");
            }
            return DomDocumentHelper.create();
        }
        else
        {
            Document document = DomDocumentHelper.create(localData);
            return document;
        }
        }
    

        public virtual String getDataFile()
        {
        return this.dataFileName;
        }
    

        public virtual HashMap toHashMap()
        {
        TransformInfoData transformInfoData = TransformInfoData.getInstance();
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.put(transformInfoData.NAME, this.name);
        hashMap.put(StoreFrontData.getInstance().NAME, this.storeName);
        hashMap.put(transformInfoData.OBJECTFILENAME, this.objectFileName);
        hashMap.put(transformInfoData.OBJECT, this.anyType);
        hashMap.put(transformInfoData.OBJECTCONFIGFILENAME, this.getObjectConfigFile());
        hashMap.put(transformInfoData.OBJECTCONFIG, Encoder.encode(JString.getBytes(JR.toString(this.getObjectConfigInterface()))));
        hashMap.put(transformInfoData.TEMPLATEFILENAME, this.templateFileName);
        hashMap.put(transformInfoData.TEMPLATE, this.template);
        hashMap.put(transformInfoData.DATAFILENAME, this.dataFileName);
        hashMap.put(transformInfoData.DATA, Encoder.encode(JString.getBytes(this.data)));
        Calendar calendar = Calendar.getInstance();
        String time = JString.newString(JR.toString(JR.boxLong(calendar.getTimeInMillis())));
        hashMap.put(EntryData.getInstance().LASTMODIFIED, time);
        return hashMap;
        }
    

        public virtual BasicArrayList toVector()
        {
        BasicArrayList vector = new BasicArrayListD();
        vector.add(this.name);
        vector.add(this.storeName);
        vector.add(this.objectFileName);
        vector.add(this.anyType);
        vector.add(this.getObjectConfigFile());
        vector.add(Encoder.encode(JString.getBytes(JR.toString(this.getObjectConfigInterface()))));
        vector.add(this.templateFileName);
        vector.add(this.template);
        vector.add(this.dataFileName);
        vector.add(Encoder.encode(JString.getBytes(this.data)));
        Calendar calendar = Calendar.getInstance();
        String time = JString.newString(JR.toString(JR.boxLong(calendar.getTimeInMillis())));
        vector.add(time);
        vector.add(time);
        return vector;
        }
    

        public virtual Object getKey()
        {
        return ((Object)(this.getName()));
        }
    

        public virtual void setChild()
        {
        this.isChild = true;
        }
    

        public virtual bool isChild()
        {
        return this.isChild;
        }
    

        public virtual TransformInfoObjectConfigInterface getObjectConfigInterface()
        {
        return this.objectConfigInterface;
        }
    

        public virtual void setObjectConfigInterface(TransformInfoObjectConfigInterface objectConfigInterface)
        {
        this.objectConfigInterface = objectConfigInterface;
        }
    }
}

