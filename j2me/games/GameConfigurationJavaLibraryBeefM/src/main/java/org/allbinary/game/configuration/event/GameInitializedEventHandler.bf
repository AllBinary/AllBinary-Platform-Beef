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

    public class GameInitializedEventHandler : BasicEventHandler
    {
        public static GameInitializedEventHandler gameKeyEventHandler;

        static this()
        {
            GameInitializedEventHandler.gameKeyEventHandler = new GameInitializedEventHandler();
        }
    

        public this()
        {
        }
    

        public static GameInitializedEventHandler getInstance()
        {
        return GameInitializedEventHandler.gameKeyEventHandler;
        }
    

        public override void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
        {
        GameInitializedListenerInterface gameInitializedListenerInterface = (((GameInitializedListenerInterface)(Object)(eventListenerInterface)));
        gameInitializedListenerInterface.onGameInitialized(((GameInitializedEvent)(Object)(eventObject)));
        }
    }
}

