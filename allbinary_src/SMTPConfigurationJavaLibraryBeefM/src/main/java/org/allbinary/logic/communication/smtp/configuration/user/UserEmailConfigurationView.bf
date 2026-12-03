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

    public class UserEmailConfigurationView : DomNodeInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public UserEmailConfigurationInterface userEmailConfigurationInterface;

        public void jfields_UserEmailConfigurationView()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(Node node)
        {
            this.jfields_UserEmailConfigurationView();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
        {
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        }
        this.userEmailConfigurationInterface = ((UserEmailConfigurationInterface)(Object)(new UserEmailConfiguration()));
        NodeList childNodeList = node.getChildNodes();
        Node userEmailEventsConfigurationNode = DomSearchHelper.getNodeNoThrow(UserEmailEventsConfigurationData.NAME, childNodeList);
        UserEmailEventsConfigurationView userEmailEventsConfigurationView = new UserEmailEventsConfigurationView(userEmailEventsConfigurationNode);
        this.userEmailConfigurationInterface.setUserEmailEventsConfigurationInterface(userEmailEventsConfigurationView.getUserEmailEventsConfigurationInterface());
        }
    

        public this(UserEmailConfigurationInterface userEmailConfigurationInterface)
        {
            this.jfields_UserEmailConfigurationView();
        this.userEmailConfigurationInterface = userEmailConfigurationInterface;
        }
    

        public virtual UserEmailConfigurationInterface getEmailConfigurationInterface()
        {
        return this.userEmailConfigurationInterface;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        UserEmailConfigurationMapping emailConfigurationMapping = new UserEmailConfigurationMapping(this.userEmailConfigurationInterface);
        HashMap hashMap = emailConfigurationMapping.toHashMap();
        Node node = ModDomHelper.createNameValueNodes(document, UserEmailConfigurationData.NAME, hashMap);
        UserEmailConfigurationInterface userEmailConfigurationInterface = this.getEmailConfigurationInterface();
        UserEmailEventsConfigurationInterface userEmailEventsConfigurationInterface = userEmailConfigurationInterface.getUserEmailEventsConfigurationInterface();
        UserEmailEventsConfigurationView userEmailEventsConfigurationView = new UserEmailEventsConfigurationView(userEmailEventsConfigurationInterface);
        node.appendChild(userEmailEventsConfigurationView.toXmlNode(document));
        return node;
        }
    }
}

