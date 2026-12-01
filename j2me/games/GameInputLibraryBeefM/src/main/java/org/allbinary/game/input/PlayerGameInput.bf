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

    public class PlayerGameInput : GameInput, GameKeyEventListenerInterface
    {
        public GameInputStrings gameInputStrings;
        public int32 playerInputId;

        public void jfields_PlayerGameInput()
        {
            this.gameInputStrings = GameInputStrings.getInstance();
        }
    

        public this(BasicArrayList gameKeyEventList, BasicArrayList removalGameKeyEventList, int32 playerInputId) : base(gameKeyEventList, removalGameKeyEventList)
        {
            this.jfields_PlayerGameInput();
        
        this.playerInputId = playerInputId;
        }
    

        public virtual void onPressGameKeyEvent(GameKeyEvent gameKeyEvent)
        {
        this.add(gameKeyEvent);
        this.addForRemoval(gameKeyEvent);
        }
    

        public virtual void onDownGameKeyEvent(GameKeyEvent gameKeyEvent)
        {
        this.add(gameKeyEvent);
        }
    

        public virtual void onDownKeyEvent(GameKeyEvent gameKeyEvent)
        {
        this.add(gameKeyEvent);
        this.addForRemoval(gameKeyEvent);
        }
    

        public virtual void onDownKey(Object gameKeyEvent)
        {
        PreLogUtil.put(JR.toString(new StringMaker().append_(CommonLabels.getInstance().START_LABEL).append_(JR.toString(gameKeyEvent))), this, this.gameInputStrings.ON_DOWN_GAME_KEY);
        }
    

        public virtual void onUpGameKeyEvent(GameKeyEvent gameKeyEvent)
        {
        this.addForRemoval(gameKeyEvent);
        }
    

        public virtual void onUpKeyEvent(Object gameKeyEvent)
        {
        }
    

        public virtual void onEvent(AllBinaryEventObject eventObject)
        {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
        }
    

        public virtual int32 getPlayerInputId()
        {
        return this.playerInputId;
        }
    }
}

