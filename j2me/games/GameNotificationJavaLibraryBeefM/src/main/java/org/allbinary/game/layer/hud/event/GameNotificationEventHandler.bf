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

    public class GameNotificationEventHandler : BasicEventHandler
    {
        public bool enabled;
        public static GameNotificationEventHandler instance;

        static this()
        {
            GameNotificationEventHandler.instance = new GameNotificationEventHandler();
        }

        public void jfields_GameNotificationEventHandler()
        {
            this.enabled = true;
        }
    

        public this()
        {
            this.jfields_GameNotificationEventHandler();
        }
    

        public override void removeAllListeners()
        {
        EventListenerInterface eventListenerInterface = NullEventListener.NULL_EVENT_LISTENER;
        BasicArrayList list = this.eventListenerInterfaceList;
        if (list.size() > 0)
        {
            eventListenerInterface = ((EventListenerInterface)(Object)(list.objectArray[0]));
        }
        base.removeAllListeners();
        if (!JR.same(eventListenerInterface, NullEventListener.NULL_EVENT_LISTENER))
        {
            this.addListenerInterface(eventListenerInterface);
        }
        }
    

        public static GameNotificationEventHandler getInstance()
        {
        return GameNotificationEventHandler.instance;
        }
    

        public override void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
        {
        if (!(this.enabled))
        {
            return;
        }
        GameNotificationListenerInterface gameNotificationListenerInterface = ((GameNotificationListenerInterface)(Object)(eventListenerInterface));
        gameNotificationListenerInterface.onGameNotificationEvent(((GameNotificationEvent)(Object)(eventObject)));
        }
    }
}

