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

    public class GameKeyEventFactory
    {
        public LogUtil logUtil;
        public int32 TOUCH_BUTTON_SOURCE_ID;
        public int32 MOTION_GESTURE_SOURCE_ID;
        public int32 MAX_SOURCES;
        public GameKeyEvent[][] ARRAY;
        public static Object instance;

        static this()
        {
            GameKeyEventFactory.instance = NullUtil.getInstance().NULL_OBJECT;
        }

        public void jfields_GameKeyEventFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.TOUCH_BUTTON_SOURCE_ID = 2;
            this.MOTION_GESTURE_SOURCE_ID = 3;
            this.MAX_SOURCES = 4;
            this.ARRAY = JR.newArray2<GameKeyEvent>(this.MAX_SOURCES, InputFactory.getInstance().MAX);
        }
    

        public static GameKeyEventFactory getInstance()
        {
        if (JR.same(GameKeyEventFactory.instance, NullUtil.getInstance().NULL_OBJECT))
        {
            GameKeyEventFactory.instance = new GameKeyEventFactory();
        }
        return ((GameKeyEventFactory)(Object)(GameKeyEventFactory.instance));
        }
    

        public this()
        {
            this.jfields_GameKeyEventFactory();
        }
    

        public virtual void init()
        {
        NullUtil nullUtil = NullUtil.getInstance();
        int32 size = InputFactory.getInstance().MAX;
        for (int32 index = this.MAX_SOURCES; (--index) >= 0; )
        {
            for (int32 index2 = size; (--index2) >= 0; )
            {
                this.ARRAY[index][index2] = GameKeyEvent.createEvent(nullUtil.NULL_OBJECT, index, index2);
            }
        }
        }
    

        public virtual GameKeyEvent getInstanceForKey(GameKeyEventSourceInterface anyType, int32 key)
        {
        GameKeyEvent gameKeyEvent = this.ARRAY[anyType.getSourceId()][key];
        return gameKeyEvent;
        }
    

        public virtual GameKeyEvent getInstanceForInput(GameKeyEventSourceInterface anyType, Input input)
        {
        GameKeyEvent gameKeyEvent = this.ARRAY[anyType.getSourceId()][input.getId()];
        return gameKeyEvent;
        }
    }
}

