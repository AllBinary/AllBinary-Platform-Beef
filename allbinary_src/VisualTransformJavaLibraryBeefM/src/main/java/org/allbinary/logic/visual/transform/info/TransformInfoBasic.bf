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

    public class TransformInfoBasic : AbContext, TransformInfoHttpInterface
    {
        public StoreFrontInterface storeFrontInterface;
    

        public this(StoreFrontInterface storeFrontInterface, HashMap propertiesHashMap, PageContext pageContext) : base(propertiesHashMap, pageContext)
        {
        
        this.storeFrontInterface = storeFrontInterface;
        }
    

        public virtual String getStoreName()
        {
        return this.storeFrontInterface.getName();
        }
    

        public virtual String log()
        {
        return this.commonStrings.NOT_IMPLEMENTED;
        }
    

        public virtual void override_(HashMap hashMap)
        {
        }
    

        public virtual String getName()
        {
        return null;
        }
    

        public virtual String getObjectFile()
        {
        return null;
        }
    

        public virtual Object getObject()
        {
        return null;
        }
    

        public virtual TransformInfoObjectConfigInterface getObjectConfigInterface()
        {
        return null;
        }
    

        public virtual void setObjectConfigInterface(TransformInfoObjectConfigInterface transformInfoObjectConfigInterface)
        {
        }
    

        public virtual AbPath getTemplateFilePath()
        {
        return null;
        }
    

        public virtual String getTemplateFile()
        {
        return null;
        }
    

        public virtual String getTemplate()
        {
        return null;
        }
    

        public virtual AbPath getDataFilePath()
        {
        return null;
        }
    

        public virtual String getDataFile()
        {
        return null;
        }
    

        public virtual Document getDataDocument()
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return default; }
        }
    

        public virtual void setName(String value)
        {
        }
    

        public virtual void setStoreName(String value)
        {
        }
    

        public virtual void setObjectFile(String value)
        {
        }
    

        public virtual void setObject(Object anyType)
        {
        }
    

        public virtual void setObjectConfigFile(String value)
        {
        }
    

        public virtual void setTemplateFile(String value)
        {
        }
    

        public virtual void setTemplate(String value)
        {
        }
    

        public virtual void setDataFile(String value)
        {
        }
    

        public virtual void setData(String value)
        {
        }
    

        public virtual void setChild()
        {
        }
    

        public virtual bool isChild()
        {
        return true;
        }
    

        public virtual String getImportUriPath()
        {
        return null;
        }
    

        public virtual void setImportUriPath(String importUriPath)
        {
        }
    

        public virtual Object getKey()
        {
        return null;
        }
    

        public virtual BasicArrayList toVector()
        {
        return null;
        }
    

        public virtual HashMap toHashMap()
        {
        return null;
        }
    

        public override WeblisketSessionInterface getWeblisketSession()
        {
        return base.getWeblisketSession();
        }
    

        public override PageContext getPageContext()
        {
        return base.getPageContext();
        }
    

        public override HashMap getPropertiesHashMap()
        {
        return base.getPropertiesHashMap();
        }
    }
}

