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

    public class GameKeyFromMotionGestureEventListener : CompleteMotionGestureInputEventListener
    {
        public LogUtil logUtil;
        public GameKeyEvent previousGameKeyEvent;

        public this()
        {
            this.jfields_GameKeyFromMotionGestureEventListener();
        }

        public void jfields_GameKeyFromMotionGestureEventListener()
        {
            this.logUtil = LogUtil.getInstance();
            this.previousGameKeyEvent = GameKeyEvent.NONE;
        }
    

        public override void onEvent(AllBinaryEventObject eventObject)
        {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
        }
    

        public override void onCompleteMotionGestureInputEvent(CompleteMotionGestureInputEvent completeMotionGestureInputEvent)
        {
        {
            GameKeyCompleteMotionGestureInputEvent gameKeyCompleteMotionGestureInputEvent = ((GameKeyCompleteMotionGestureInputEvent)(Object)(completeMotionGestureInputEvent));
            GameKeyEvent gameKeyEvent = gameKeyCompleteMotionGestureInputEvent.getGameKeyEvent();
            if (!JR.same(gameKeyEvent, this.previousGameKeyEvent))
            {
                if (!JR.same(this.previousGameKeyEvent, GameKeyEvent.NONE))
                {
                    UpGameKeyEventHandler.getInstance().fireEvent(this.previousGameKeyEvent);
                }
                this.previousGameKeyEvent = gameKeyEvent;
                if ((gameKeyEvent != null) && (!JR.same(gameKeyEvent, GameKeyEvent.NONE)))
                {
                    DownGameKeyEventHandler.getInstance().fireEvent(gameKeyEvent);
                }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "onCompleteMotionGestureInputEvent", e);
        }
        }
    }
}

