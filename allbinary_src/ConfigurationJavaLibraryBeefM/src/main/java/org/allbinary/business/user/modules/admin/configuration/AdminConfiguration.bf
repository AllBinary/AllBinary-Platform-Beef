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

    public class AdminConfiguration : AdminConfigurationInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public ContextConfigurationInterface contextConfigurationInterface;

        public void jfields_AdminConfiguration()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_AdminConfiguration();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.contextConfigurationInterface = ContextConfigurationInterfaceFactory.getInstance().getInstance(AdminConfigurationData.CONTEXTNAME);
        }
    

        public this(HttpServletRequest request)
        {
            this.jfields_AdminConfiguration();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.getFormData(new RequestParams(request).toHashMap());
        }
    

        public this(HashMap storeHashMap)
        {
            this.jfields_AdminConfiguration();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.getFormData(storeHashMap);
        }
    

        public void getFormData(HashMap storeHashMap)
        {
        this.logUtil.putF(this.commonStrings.START, this, "getFormData");
        this.setContextConfigurationInterface(((ContextConfigurationInterface)(Object)(new ContextConfiguration(storeHashMap))));
        }
    

        public virtual void write()
        {
        ContextConfigurationDomDocumentMapping contextConfigurationDomDocumentMapping = new ContextConfigurationDomDocumentMapping(this.getContextConfigurationInterface());
        CryptFileWriter cryptFileWriter = new CryptFileWriter(ContextConfigurationData.getInstance().UNCRYPTED_EXTENSION, ContextConfigurationData.getInstance().ENCRYPTED_EXTENSION);
        cryptFileWriter.write(ContextConfigurationPathUtil.getAbPath(AdminConfigurationData.CONTEXTNAME), contextConfigurationDomDocumentMapping.toXmlDoc());
        }
    

        public virtual ContextConfigurationInterface getContextConfigurationInterface()
        {
        return this.contextConfigurationInterface;
        }
    

        public virtual void setContextConfigurationInterface(ContextConfigurationInterface contextConfigurationInterface)
        {
        this.contextConfigurationInterface = contextConfigurationInterface;
        }
    }
}

