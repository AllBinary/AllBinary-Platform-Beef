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

    public class ContextConfigurationInterfaceFactory
    {
        public static ContextConfigurationInterfaceFactory instance;

        static this()
        {
            ContextConfigurationInterfaceFactory.instance = new ContextConfigurationInterfaceFactory();
        }
    

        public static ContextConfigurationInterfaceFactory getInstance()
        {
        return ContextConfigurationInterfaceFactory.instance;
        }
    

        public this()
        {
        }
    

        public virtual ContextConfigurationInterface getInstance(Document document)
        {
        ContextConfigurationData contextConfigurationData = ContextConfigurationData.getInstance();
        Node contextConfigurationNode = DomSearchHelper.getNode(contextConfigurationData.NAME, document.getChildNodes());
        return ((ContextConfigurationInterface)(Object)(new ContextConfigurationView(contextConfigurationNode).getContextConfigurationInterface()));
        }
    

        public virtual ContextConfigurationInterface getInstance(String contextName)
        {
        AbPath abPath = ContextConfigurationPathUtil.getAbPath(contextName);
        ContextConfigurationData contextConfigurationData = ContextConfigurationData.getInstance();
        String documentString = new CryptFileReader(contextConfigurationData.UNCRYPTED_EXTENSION, contextConfigurationData.ENCRYPTED_EXTENSION).get(abPath);
        Document document = DomDocumentHelper.create(documentString);
        return this.getInstance(document);
        }
    }
}

