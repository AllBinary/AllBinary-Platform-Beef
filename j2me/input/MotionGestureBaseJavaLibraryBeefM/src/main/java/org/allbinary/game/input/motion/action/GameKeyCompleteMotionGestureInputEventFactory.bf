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

    public class GameKeyCompleteMotionGestureInputEventFactory
    {
        public LogUtil logUtil;
        public BasicArrayList eventList;
        public static GameKeyCompleteMotionGestureInputEventFactory SINGLETON;

        static this()
        {
            GameKeyCompleteMotionGestureInputEventFactory.SINGLETON = new GameKeyCompleteMotionGestureInputEventFactory();
        }

        public this()
        {
            this.jfields_GameKeyCompleteMotionGestureInputEventFactory();
        }

        public void jfields_GameKeyCompleteMotionGestureInputEventFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.eventList = new BasicArrayListD();
        }
    

        public static GameKeyCompleteMotionGestureInputEventFactory getInstance()
        {
        return GameKeyCompleteMotionGestureInputEventFactory.SINGLETON;
        }
    

        public virtual void add(GameKeyCompleteMotionGestureInputEvent gameKeyCompleteMotionGestureInputEvent)
        {
        this.eventList.add(gameKeyCompleteMotionGestureInputEvent);
        }
    

        public virtual void updateAll()
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(CommonLabels.getInstance().START_LABEL).appendint(this.eventList.size())), this, "updateAll");
        for (int32 index = this.eventList.size() - 1; index >= 0; index--)
        {
            GameKeyCompleteMotionGestureInputEvent gameKeyCompleteMotionGestureInputEvent = ((GameKeyCompleteMotionGestureInputEvent)(Object)(this.eventList.objectArray[index]));
            gameKeyCompleteMotionGestureInputEvent.update();
        }
        }
    }
}

