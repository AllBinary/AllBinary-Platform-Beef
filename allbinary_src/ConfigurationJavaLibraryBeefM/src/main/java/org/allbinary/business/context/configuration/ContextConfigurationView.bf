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

    public class ContextConfigurationView : DomNodeInterface
    {
        public ContextConfigurationInterface contextConfigurationInterface;
    

        public this(Node node)
        {
        NodeList childNodeList = node.getChildNodes();
        this.contextConfigurationInterface = new ContextConfiguration();
        Node emailConfigurationNode = DomSearchHelper.getNode(EmailServerConfigurationData.NAME, childNodeList);
        EmailServerConfigurationView emailServerConfigurationView = new EmailServerConfigurationView(emailConfigurationNode);
        this.contextConfigurationInterface.setEmailServerConfigurationInterface(((EmailServerConfigurationInterface)(Object)(emailServerConfigurationView.getEmailConfigurationInterface())));
        }
    

        public this(ContextConfigurationInterface contextConfigurationInterface)
        {
        this.contextConfigurationInterface = contextConfigurationInterface;
        }
    

        public virtual ContextConfigurationInterface getContextConfigurationInterface()
        {
        return this.contextConfigurationInterface;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        Node node = document.createElement(ContextConfigurationData.getInstance().NAME);
        EmailServerConfigurationView emailServerConfigurationView = new EmailServerConfigurationView(this.getContextConfigurationInterface().getEmailServerConfigurationInterface());
        node.appendChild(emailServerConfigurationView.toXmlNode(document));
        return node;
        }
    }
}

