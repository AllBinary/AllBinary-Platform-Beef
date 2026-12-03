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

    public class UserConfigurationView : DomNodeInterface
    {
        public UserConfigurationInterface userConfigurationInterface;
    

        public this(Node node)
        {
        this.userConfigurationInterface = ((UserConfigurationInterface)(Object)(new UserConfiguration()));
        NodeList childNodeList = node.getChildNodes();
        Node emailConfigurationNode = DomSearchHelper.getNode(UserEmailConfigurationData.NAME, childNodeList);
        UserEmailConfigurationView userEmailConfigurationView = new UserEmailConfigurationView(emailConfigurationNode);
        UserEmailConfigurationInterface userEmailConfigurationInterface = ((UserEmailConfigurationInterface)(Object)(userEmailConfigurationView.getEmailConfigurationInterface()));
        this.userConfigurationInterface.setUserEmailConfigurationInterface(userEmailConfigurationInterface);
        Node timeCreatedNode = DomSearchHelper.getNode(EntryData.getInstance().TIMECREATED, childNodeList);
        TimeCreatedView timeCreatedView = new TimeCreatedView(timeCreatedNode);
        this.userConfigurationInterface.setTimeCreated(timeCreatedView.getTimeCreated());
        Node timeLastModifiedNode = DomSearchHelper.getNode(EntryData.getInstance().LASTMODIFIED, childNodeList);
        TimeLastModifiedView timeLastModifiedView = new TimeLastModifiedView(timeLastModifiedNode);
        this.userConfigurationInterface.setTimeLastModified(timeLastModifiedView.getTimeLastModified());
        }
    

        public this(UserConfigurationInterface userConfigurationInterface)
        {
        this.userConfigurationInterface = userConfigurationInterface;
        }
    

        public virtual UserConfigurationInterface getUserConfigurationInterface()
        {
        return this.userConfigurationInterface;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        Node node = document.createElement(UserConfigurationData.NAME);
        UserEmailConfigurationView userEmailConfigurationView = new UserEmailConfigurationView(this.userConfigurationInterface.getUserEmailConfigurationInterface());
        node.appendChild(userEmailConfigurationView.toXmlNode(document));
        TimeCreatedView timeCreatedView = new TimeCreatedView(this.userConfigurationInterface.getTimeCreated());
        node.appendChild(timeCreatedView.toXmlNode(document));
        TimeLastModifiedView timeLastModifiedView = new TimeLastModifiedView(this.userConfigurationInterface.getTimeLastModified());
        node.appendChild(timeLastModifiedView.toXmlNode(document));
        return node;
        }
    }
}

