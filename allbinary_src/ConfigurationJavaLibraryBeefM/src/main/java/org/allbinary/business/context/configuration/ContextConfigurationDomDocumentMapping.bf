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

    public class ContextConfigurationDomDocumentMapping : DomDocumentMappingInterface
    {
        public ContextConfigurationInterface contextConfigurationInterface;
    

        public this(ContextConfigurationInterface contextConfigurationInterface)
        {
        this.contextConfigurationInterface = contextConfigurationInterface;
        }
    

        public virtual Document toXmlDoc()
        {
        Document document = DomDocumentHelper.create();
        Node node = new ContextConfigurationView(this.contextConfigurationInterface).toXmlNode(document);
        document.appendChild(node);
        return document;
        }
    

        public virtual String toDomDocumentString()
        {
        return XmlDocumentHelper.toString(this.toXmlDoc());
        }
    }
}

