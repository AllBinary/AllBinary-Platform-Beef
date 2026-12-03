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

    public class UserEmailEventsConfigurationView : DomNodeInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public UserEmailEventsConfigurationInterface userEmailEventsConfigurationInterface;

        public void jfields_UserEmailEventsConfigurationView()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(Node node)
        {
            this.jfields_UserEmailEventsConfigurationView();
        this.userEmailEventsConfigurationInterface = ((UserEmailEventsConfigurationInterface)(Object)(new UserEmailEventsConfiguration()));
        NodeList childNodeList = node.getChildNodes();
        BasicArrayList emailEventConfigurationNodeVector = DomSearchHelper.getAllNodesNoThrow(UserEmailEventConfigurationData.NAME, childNodeList);
        int32 size = emailEventConfigurationNodeVector.size();
        for (int32 index = 0; index < size; index++)
        {
            Node userEmailConfigurationNode = ((Node)(Object)(emailEventConfigurationNodeVector.get(index)));
            UserEmailEventConfigurationView userEmailEventConfigurationView = new UserEmailEventConfigurationView(userEmailConfigurationNode);
            this.userEmailEventsConfigurationInterface.addUserEmailEventConfiguration(userEmailEventConfigurationView.getUserEmailEventConfigurationInterface());
        }
        }
    

        public this(UserEmailEventsConfigurationInterface userEmailEventsConfigurationInterface)
        {
            this.jfields_UserEmailEventsConfigurationView();
        this.userEmailEventsConfigurationInterface = userEmailEventsConfigurationInterface;
        }
    

        public virtual UserEmailEventsConfigurationInterface getUserEmailEventsConfigurationInterface()
        {
        return this.userEmailEventsConfigurationInterface;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        UserEmailEventsConfigurationMapping userEmailConfigurationMapping = new UserEmailEventsConfigurationMapping(this.userEmailEventsConfigurationInterface);
        Node node = document.createElement(UserEmailEventsConfigurationData.NAME);
        HashMap emailEventHashMap = this.getUserEmailEventsConfigurationInterface().getEventConfigurationHashMap();
        Set set = emailEventHashMap.keySet();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
        {
            this.logUtil.putF(JR.cat("Number Of Email Events Specified in file: ", JR.str(set.size())), this, this.commonStrings.CONSTRUCTOR);
        }
        Object[] eventNameArray = set.toArray();
        int32 size = ((int32)eventNameArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            String eventName = ((String)(Object)(eventNameArray[index]));
            UserEmailEventConfigurationInterface userEmailEventsConfigurationInterface = ((UserEmailEventConfigurationInterface)(Object)(emailEventHashMap.get(eventName)));
            UserEmailEventConfigurationView userEmailEventConfigurationView = new UserEmailEventConfigurationView(userEmailEventsConfigurationInterface);
            node.appendChild(userEmailEventConfigurationView.toXmlNode(document));
        }
        return node;
        }
    }
}

