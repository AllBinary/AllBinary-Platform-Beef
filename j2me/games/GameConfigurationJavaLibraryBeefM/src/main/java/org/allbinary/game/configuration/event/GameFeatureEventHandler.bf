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

    public class GameFeatureEventHandler : BasicEventHandler
    {
        public static GameFeatureEventHandler gameKeyEventHandler;

        static this()
        {
            GameFeatureEventHandler.gameKeyEventHandler = new GameFeatureEventHandler();
        }
    

        public this()
        {
        }
    

        public static GameFeatureEventHandler getInstance()
        {
        return GameFeatureEventHandler.gameKeyEventHandler;
        }
    

        public override void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
        {
        GameFeatureListenerInterface gameFeatureListenerInterface = (((GameFeatureListenerInterface)(Object)(eventListenerInterface)));
        gameFeatureListenerInterface.onGameFeatureChange(((GameFeatureEvent)(Object)(eventObject)));
        }
    }
}

