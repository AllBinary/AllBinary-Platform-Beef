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

    public class EmailEventHandlerUtil
    {
        public LogUtil logUtil;
        public static EmailEventHandlerUtil instance;

        static this()
        {
            EmailEventHandlerUtil.instance = new EmailEventHandlerUtil();
        }

        public void jfields_EmailEventHandlerUtil()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static EmailEventHandlerUtil getInstance()
        {
        return EmailEventHandlerUtil.instance;
        }
    

        public this()
        {
            this.jfields_EmailEventHandlerUtil();
        }
    

        public virtual UserEmailEventHandler getEventHandler(AbeClientInformationInterface abeClientInformation, UserEmailEventNameData userEmailEventNameData, BasicArrayList userVector)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("Returning UserEmailEventHandler for ");
            stringBuffer.appendint(userVector.size());
            stringBuffer.append_(" users.");
            this.logUtil.putF(JR.toString(stringBuffer), this, "getEventHandler");
        }
        UserEmailEventHandler userEmailEventHandler = new UserEmailEventHandler();
        userEmailEventHandler.addListener(new LogUserEmailEventListenerModule());
        int32 size = userVector.size();
        for (int32 index = 0; index < size; index++)
        {
            UserInterface userInterface = ((UserInterface)(Object)(userVector.get(index)));
            BasicArrayList vector = EmailEventHandlerUtil.getUserEmailEventListenerVector(abeClientInformation, userEmailEventNameData, userInterface);
            userEmailEventHandler.addListener(vector);
        }
        return userEmailEventHandler;
        }
    

        public static BasicArrayList getUserEmailEventListenerVector(AbeClientInformationInterface abeClientInformation, UserEmailEventNameData userEmailEventNameData, UserInterface userInterface)
        {
        UserConfigurationInterface userConfigurationInterface = userInterface.getUserConfigurationInterface();
        UserEmailConfigurationInterface userEmailConfigurationInterface = userConfigurationInterface.getUserEmailConfigurationInterface();
        UserEmailEventsConfigurationInterface userEmailEventsConfigurationInterface = userEmailConfigurationInterface.getUserEmailEventsConfigurationInterface();
        UserEmailEventListenerInterface userEmailEventListenerInterface = userEmailEventsConfigurationInterface.getEventListener(abeClientInformation, userEmailEventNameData, userInterface);
        BasicArrayList vector = new BasicArrayListD();
        vector.add(userEmailEventListenerInterface);
        return vector;
        }
    }
}

