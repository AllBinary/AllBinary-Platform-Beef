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

    public class MirrorMotionGestureEventUtil
    {
        public MotionEventCircularPool motionEventCircularPool;
        public static MirrorMotionGestureEventUtil instance;

        static this()
        {
            MirrorMotionGestureEventUtil.instance = new MirrorMotionGestureEventUtil();
        }
    

        public this()
        {
        this.motionEventCircularPool = MotionEventCircularPool.createPool(JInteger.MAX_VALUE);
        }
    

        public virtual MotionGestureEvent mirrorVerticle(MotionGestureEvent motionGestureEvent, int32 halfWidth)
        {
        MotionGestureEvent event = this.motionEventCircularPool.getInstance(motionGestureEvent.getMotionGesture());
        int32 previousNewX = this.getNewX(motionGestureEvent.getPreviousPoint().getX(), halfWidth);
        int32 currentNewX = this.getNewX(motionGestureEvent.getCurrentPoint().getX(), halfWidth);
        PointFactory pointFactory = PointFactory.getInstance();
        GPoint mirroredPreviousPoint = pointFactory.createXY(previousNewX, motionGestureEvent.getPreviousPoint().getY());
        GPoint mirroredCurrentPoint = pointFactory.createXY(currentNewX, motionGestureEvent.getCurrentPoint().getY());
        event.setPreviousPoint(mirroredPreviousPoint);
        event.setCurrentPoint(mirroredCurrentPoint);
        return event;
        }
    

        public virtual int32 getNewX(int32 x, int32 halfWidth)
        {
        int32 newX = 0;
        if (x > halfWidth)
        {
            newX = halfWidth - (x - halfWidth);
        }
        else
        {
            newX = halfWidth + (halfWidth - x);
        }
        return newX;
        }
    

        public static MirrorMotionGestureEventUtil getInstance()
        {
        return MirrorMotionGestureEventUtil.instance;
        }
    }
}

