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

    public class GameInputProcessor
    {
        public static GameInputProcessor instance;

        static this()
        {
            GameInputProcessor.instance = new GameInputProcessor();
        }
    

        public static GameInputProcessor getInstance()
        {
        return GameInputProcessor.instance;
        }
    

        public this()
        {
        }
    

        public virtual void processEvent(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent)
        {
        }
    

        public virtual void processReleasedEvent(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent)
        {
        }
    

        public virtual void processAnalog(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent, int32 analogValue)
        {
        }
    

        public virtual void process(AllBinaryLayerManager allbinaryLayerManager, Object keyAsInteger)
        {
        }
    

        public virtual void processReleased(AllBinaryLayerManager allbinaryLayerManager, Object keyAsInteger)
        {
        }
    }
}

