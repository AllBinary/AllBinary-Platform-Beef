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

    public class GameMidletEventHandler : BasicEventHandler
    {
        public static GameMidletEventHandler gameKeyEventHandler;

        static this()
        {
            GameMidletEventHandler.gameKeyEventHandler = new GameMidletEventHandler();
        }
    

        public this()
        {
        }
    

        public static GameMidletEventHandler getInstance()
        {
        return GameMidletEventHandler.gameKeyEventHandler;
        }
    

        public override void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
        {
        GameMidletEventListener gameMidletEventListener = ((GameMidletEventListener)(Object)(eventListenerInterface));
        gameMidletEventListener.onGameEnd(eventObject);
        }
    }
}

