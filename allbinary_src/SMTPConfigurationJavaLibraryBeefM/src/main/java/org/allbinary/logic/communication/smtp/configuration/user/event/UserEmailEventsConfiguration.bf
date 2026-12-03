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

    public class UserEmailEventsConfiguration : UserEmailEventsConfigurationInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public HashMap emailEventHashMap;

        public void jfields_UserEmailEventsConfiguration()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_UserEmailEventsConfiguration();
        this.init();
        }
    

        public this(HashMap hashMap)
        {
            this.jfields_UserEmailEventsConfiguration();
        this.init();
        }
    

        public void init()
        {
        this.emailEventHashMap = StdUtil.getInstance().createHashMap();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
        {
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, " Constructor");
        }
        }
    

        public virtual HashMap getEventConfigurationHashMap()
        {
        return this.emailEventHashMap;
        }
    

        public virtual void addUserEmailEventConfiguration(UserEmailEventConfigurationInterface userEmailEventConfigurationInterface)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
        {
            this.logUtil.putF(JR.cat("Adding: ", JR.str(userEmailEventConfigurationInterface.log())), this, "addUserEmailEventConfiguration");
        }
        this.emailEventHashMap.put(userEmailEventConfigurationInterface.getName(), userEmailEventConfigurationInterface);
        }
    

        public virtual UserEmailEventListenerInterface getEventListener(AbeClientInformationInterface abeClientInformation, UserEmailEventNameData userEmailEventNameData, UserInterface userInterface)
        {
        UserEmailEventConfigurationInterface userEmailEventConfigurationInterface = ((UserEmailEventConfigurationInterface)(Object)(this.emailEventHashMap.get(JR.toString(userEmailEventNameData))));
        return UserEmailEventListenerFactory.getInstance(abeClientInformation, userEmailEventConfigurationInterface, userInterface);
        }
    }
}

