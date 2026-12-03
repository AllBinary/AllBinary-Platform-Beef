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

    public class EmailServerConfigurationView : DomNodeInterface
    {
        public EmailServerConfigurationInterface emailServerConfigurationInterface;
    

        public this(Node node)
        {
        NodeList childNodeList = node.getChildNodes();
        String server = DomNodeHelper.getTextNodeValue(EmailServerConfigurationData.SERVER, childNodeList);
        String accountName = DomNodeHelper.getTextNodeValue(EmailServerConfigurationData.ACCOUNT, childNodeList);
        String password = DomNodeHelper.getTextNodeValue(EmailServerConfigurationData.PASSWORD, childNodeList);
        this.emailServerConfigurationInterface = ((EmailServerConfigurationInterface)(Object)(new EmailServerConfiguration(accountName, password, server)));
        }
    

        public this(EmailServerConfigurationInterface emailServerConfigurationInterface)
        {
        this.emailServerConfigurationInterface = emailServerConfigurationInterface;
        }
    

        public virtual EmailServerConfigurationInterface getEmailConfigurationInterface()
        {
        return this.emailServerConfigurationInterface;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        EmailServerConfigurationMapping emailConfigurationMapping = new EmailServerConfigurationMapping(this.emailServerConfigurationInterface);
        HashMap hashMap = emailConfigurationMapping.toHashMap();
        Node node = ModDomHelper.createNodeWithValueNodes(document, EmailServerConfigurationData.NAME, hashMap);
        return node;
        }
    }
}

