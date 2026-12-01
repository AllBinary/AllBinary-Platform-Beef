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

    public class UserConfigurationDomDocumentMapping : DomDocumentMappingInterface
    {
        public UserConfigurationInterface userConfigurationInterface;
    

        public this(UserConfigurationInterface userConfigurationInterface)
        {
        this.userConfigurationInterface = userConfigurationInterface;
        }
    

        public virtual Document toXmlDoc()
        {
        Document document = DomDocumentHelper.create();
        Node node = new UserConfigurationView(this.userConfigurationInterface).toXmlNode(document);
        document.appendChild(node);
        return document;
        }
    

        public virtual String toDomDocumentString()
        {
        return XmlDocumentHelper.toString(this.toXmlDoc());
        }
    }
}

