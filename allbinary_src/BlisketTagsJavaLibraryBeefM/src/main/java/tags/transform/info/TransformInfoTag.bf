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

    public class TransformInfoTag : ModifyTag
    {
        public LogUtil logUtil;
        public String name;
        public String storeName;
        public String objectFile;
        public String anyType;
        public String objectConfigFile;
        public String objectConfig;
        public String templateFile;
        public String template;
        public String dataFile;
        public String data;
        public String type;

        public void jfields_TransformInfoTag()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this() : base(new TransformInfoRequestHelperFactory())
        {
            this.jfields_TransformInfoTag();
        
        }
    

        public this(TagHelperFactoryInterface tagHelperFactoryInterface) : base(tagHelperFactoryInterface)
        {
            this.jfields_TransformInfoTag();
        
        }
    

        public virtual void setName(String value)
        {
        this.name = value;
        this.getPropertiesHashMap().put(TransformInfoData.getInstance().NAME, this.name);
        }
    

        public virtual void setStoreName(String value)
        {
        this.storeName = value;
        this.getPropertiesHashMap().put(StoreFrontData.getInstance().NAME, this.storeName);
        }
    

        public virtual void setObjectFile(String value)
        {
        this.objectFile = value;
        this.getPropertiesHashMap().put(TransformInfoData.getInstance().OBJECTFILENAME, this.objectFile);
        }
    

        public virtual void setObject(String value)
        {
        this.anyType = value;
        this.getPropertiesHashMap().put(TransformInfoData.getInstance().OBJECT, this.anyType);
        }
    

        public virtual void setTemplateFile(String value)
        {
        this.templateFile = value;
        this.getPropertiesHashMap().put(TransformInfoData.getInstance().TEMPLATEFILENAME, this.templateFile);
        }
    

        public virtual void setTemplate(String value)
        {
        this.template = value;
        this.getPropertiesHashMap().put(TransformInfoData.getInstance().TEMPLATE, this.template);
        }
    

        public virtual void setDataFile(String value)
        {
        this.dataFile = value;
        this.getPropertiesHashMap().put(TransformInfoData.getInstance().DATAFILENAME, this.dataFile);
        }
    

        public virtual void setData(String value)
        {
        this.data = value;
        this.getPropertiesHashMap().put(TransformInfoData.getInstance().DATA, this.data);
        }
    

        public virtual void setObjectConfigFile(String value)
        {
        this.objectConfigFile = value;
        this.getPropertiesHashMap().put(TransformInfoData.getInstance().OBJECTCONFIGFILENAME, this.objectConfigFile);
        }
    

        public virtual void setObjectConfig(String value)
        {
        this.objectConfig = value;
        this.getPropertiesHashMap().put(TransformInfoData.getInstance().OBJECTCONFIG, this.objectConfig);
        }
    

        public virtual void setType(String value)
        {
        this.type = value;
        this.getPropertiesHashMap().put(OutputTypeData.getInstance().NAME, this.type);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
        {
            this.logUtil.putF(JR.cat("TransformInfoTag type set: ", JR.str(this.type)), this, "setType");
        }
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual String getObjectFile()
        {
        return this.objectFile;
        }
    

        public override int32 doStartTag()
        {
        {
            return base.doStartTag();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return TransformInfoTag.SKIP_BODY;
        }
        }
    }
}

