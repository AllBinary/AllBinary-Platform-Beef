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

    public class DemoGameMidletEventHandler : BasicEventHandler
    {
        public static DemoGameMidletEventHandler gameKeyEventHandler;

        static this()
        {
            DemoGameMidletEventHandler.gameKeyEventHandler = new DemoGameMidletEventHandler();
        }
    

        public this()
        {
        }
    

        public static DemoGameMidletEventHandler getInstance()
        {
        return DemoGameMidletEventHandler.gameKeyEventHandler;
        }
    

        public override void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
        {
        DemoGameMidletEventListener demoGameMidletEventListener = ((DemoGameMidletEventListener)(Object)(eventListenerInterface));
        demoGameMidletEventListener.onDemoGameMidletEvent(((DemoGameMidletEvent)(Object)(eventObject)));
        }
    }
}

