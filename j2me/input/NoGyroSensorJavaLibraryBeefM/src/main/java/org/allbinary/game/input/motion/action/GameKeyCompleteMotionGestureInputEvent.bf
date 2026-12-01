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

    public class GameKeyCompleteMotionGestureInputEvent : CompleteMotionGestureInputEvent, GameKeyEventSourceInterface
    {
        public GameKey gameKey;
        public GameKeyEvent gameKeyEvent;

        public void jfields_GameKeyCompleteMotionGestureInputEvent()
        {
            this.gameKey = GameKey.NULL_GAME_KEY;
            this.gameKeyEvent = GameKeyEvent.NONE;
        }
    

        public this(String name, MotionGestureInput motionGestureInput, InputToGameKeyMapping inputToGameKeyMapping) : base(name, motionGestureInput)
        {
            this.jfields_GameKeyCompleteMotionGestureInputEvent();
        
        }
    

        public virtual int32 getSourceId()
        {
        return 0;
        }
    

        public virtual void update()
        {
        }
    

        public virtual void setGameKeyEvent(GameKeyEvent gameKeyEvent)
        {
        this.gameKeyEvent = gameKeyEvent;
        }
    

        public virtual GameKeyEvent getGameKeyEvent()
        {
        return this.gameKeyEvent;
        }
    

        public virtual void setGameKey(GameKey gameKey)
        {
        this.gameKey = gameKey;
        }
    

        public virtual GameKey getGameKey()
        {
        return this.gameKey;
        }
    }
}

