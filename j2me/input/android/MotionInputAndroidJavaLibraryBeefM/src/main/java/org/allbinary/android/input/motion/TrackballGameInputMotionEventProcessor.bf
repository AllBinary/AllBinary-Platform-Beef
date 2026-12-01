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

    public class TrackballGameInputMotionEventProcessor : MotionEventProcessor
    {
        public LogUtil logUtil;
        public SingleKeyPressGameKeyFromMotionGestureEventListener listener;
        public CommonStrings commonStrings;
        public static TrackballGameInputMotionEventProcessor PROCESSOR;

        static this()
        {
            TrackballGameInputMotionEventProcessor.PROCESSOR = new TrackballGameInputMotionEventProcessor();
        }

        public void jfields_TrackballGameInputMotionEventProcessor()
        {
            this.logUtil = LogUtil.getInstance();
            this.listener = new SingleKeyPressGameKeyFromMotionGestureEventListener();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public static TrackballGameInputMotionEventProcessor getInstance()
        {
        return TrackballGameInputMotionEventProcessor.PROCESSOR;
        }
    

        public this()
        {
            this.jfields_TrackballGameInputMotionEventProcessor();
        }
    

        public override void process(MotionEvent motionEvent)
        {
        {
            float x = motionEvent.getX();
            float y = motionEvent.getY();
            if (x < 0)
            {
                this.listener.onCompleteMotionGestureInputEvent(LeftTrackballInputToGameKeyEventAction.getInstance());
            }
            else if (x > 0)
            {
                this.listener.onCompleteMotionGestureInputEvent(RightTrackballInputToGameKeyEventAction.getInstance());
            }
            if (y < 0)
            {
                this.listener.onCompleteMotionGestureInputEvent(UpTrackballInputToGameKeyEventAction.getInstance());
            }
            else if (y > 0)
            {
                this.listener.onCompleteMotionGestureInputEvent(DownTrackballInputToGameKeyEventAction.getInstance());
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

