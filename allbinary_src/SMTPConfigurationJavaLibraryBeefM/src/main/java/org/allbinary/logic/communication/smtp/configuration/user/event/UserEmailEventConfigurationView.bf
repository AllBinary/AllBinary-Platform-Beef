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

    public class UserEmailEventConfigurationView : DomNodeInterface
    {
        public UserEmailEventConfigurationInterface userEmailEventConfigurationInterface;
    

        public this(Node node)
        {
        NodeList childNodeList = node.getChildNodes();
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        String name = DomNodeHelper.getTextNodeValue(UserEmailEventConfigurationData.NAME, childNodeList);
        hashMap.put(UserEmailEventConfigurationData.NAME, name);
        String eventListenerClassPath = DomNodeHelper.getTextNodeValue(UserEmailEventConfigurationData.LISTENER_CLASSPATH, childNodeList);
        hashMap.put(UserEmailEventConfigurationData.LISTENER_CLASSPATH, eventListenerClassPath);
        this.setUserEmailEventConfigurationInterface(((UserEmailEventConfigurationInterface)(Object)(new UserEmailEventConfiguration(hashMap))));
        }
    

        public this(UserEmailEventConfigurationInterface userEmailEventConfigurationInterface)
        {
        this.setUserEmailEventConfigurationInterface(userEmailEventConfigurationInterface);
        }
    

        public virtual Node toXmlNode(Document document)
        {
        UserEmailEventConfigurationMapping userEmailEventConfigurationMapping = new UserEmailEventConfigurationMapping(this.getUserEmailEventConfigurationInterface());
        HashMap hashMap = userEmailEventConfigurationMapping.toHashMap();
        Node node = ModDomHelper.createNameValueNodes(document, UserEmailEventConfigurationData.NAME, hashMap);
        return node;
        }
    

        public virtual UserEmailEventConfigurationInterface getUserEmailEventConfigurationInterface()
        {
        return this.userEmailEventConfigurationInterface;
        }
    

        public virtual void setUserEmailEventConfigurationInterface(UserEmailEventConfigurationInterface userEmailEventConfigurationInterface)
        {
        this.userEmailEventConfigurationInterface = userEmailEventConfigurationInterface;
        }
    }
}

