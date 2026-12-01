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
        public GameKeyEventFactory gameKeyEventFactory;
        public int32 SOURCE_ID;
        public GameKey gameKey;
        public GameKeyEvent gameKeyEvent;
        public InputToGameKeyMapping inputToGameKeyMapping;

        public void jfields_GameKeyCompleteMotionGestureInputEvent()
        {
            this.gameKeyEventFactory = GameKeyEventFactory.getInstance();
            this.SOURCE_ID = this.gameKeyEventFactory.MOTION_GESTURE_SOURCE_ID;
            this.gameKey = GameKey.NULL_GAME_KEY;
            this.gameKeyEvent = GameKeyEvent.NONE;
        }
    

        public this(String name, MotionGestureInput motionGestureInput, InputToGameKeyMapping inputToGameKeyMapping) : base(name, motionGestureInput)
        {
            this.jfields_GameKeyCompleteMotionGestureInputEvent();
        
        this.inputToGameKeyMapping = inputToGameKeyMapping;
        GameKeyCompleteMotionGestureInputEventFactory.getInstance().add(this);
        this.update();
        }
    

        public virtual int32 getSourceId()
        {
        return this.SOURCE_ID;
        }
    

        public virtual void update()
        {
        {
            this.setGameKey(this.inputToGameKeyMapping.getInstance(this.getMotionGestureInput().getId()));
            this.setGameKeyEvent(this.gameKeyEventFactory.getInstanceForInput(this, this.getGameKey()));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.UPDATE, e);
        }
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

