// Generated Code Do Not Modify
//
// AllBinary Open License Version 1
// Copyright (c) 2009 AllBinary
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

    public class GameInputMotionEventProcessorAPI1 : BaseGameInputMotionEventProcessor
    {
        public LogUtil logUtil;
        public MotionRecognizer motionRecognizer;
        public static Object instance;

        static this()
        {
            GameInputMotionEventProcessorAPI1.instance = NullUtil.getInstance().NULL_OBJECT;
        }

        public void jfields_GameInputMotionEventProcessorAPI1()
        {
            this.logUtil = LogUtil.getInstance();
            this.motionRecognizer = new AllMotionRecognizer();
        }
    

        public static GameInputMotionEventProcessorAPI1 getInstance()
        {
        if (JR.same(GameInputMotionEventProcessorAPI1.instance, NullUtil.getInstance().NULL_OBJECT))
        {
            GameInputMotionEventProcessorAPI1.instance = new GameInputMotionEventProcessorAPI1();
        }
        return ((GameInputMotionEventProcessorAPI1)(Object)(GameInputMotionEventProcessorAPI1.instance));
        }
    

        public this()
        {
            this.jfields_GameInputMotionEventProcessorAPI1();
        }
    

        public override void process(MotionEvent motionEvent)
        {
        {
            int32 x = ((int32)(motionEvent.getX()));
            int32 y = ((int32)(motionEvent.getY()));
            int32 action = motionEvent.getAction();
            if (action == MotionEvent.ACTION_DOWN)
            {
                this.motionRecognizer.processStartMotionEvent(x, y, motionEvent.getDeviceId(), 0);
            }
            else if ((action == MotionEvent.ACTION_UP) || (action == MotionEvent.ACTION_CANCEL))
            {
                this.motionRecognizer.processEndMotionEvent(x, y, motionEvent.getDeviceId(), 0);
            }
            else if (action == MotionEvent.ACTION_MOVE)
            {
                this.motionRecognizer.processDraggedMotionEvent(x, y, motionEvent.getDeviceId(), 0);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
        }
        }
    }
}

