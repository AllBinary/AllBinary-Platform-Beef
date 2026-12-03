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

    public class AllMotionRecognizer : MotionRecognizer
    {
        public LogUtil logUtil;
        public MotionGestureRecognizer motionGestureRecognizer;
        public bool touchButtonProcessing;
        public TouchButtonRecognizer touchButtonRecognizer;
        public int32 id;
        public int32 lastX;
        public int32 lastY;
        public static int32 index;
        public static GPointCircularPool pointCircularPool;

        static this()
        {
            AllMotionRecognizer.index = 0;
            AllMotionRecognizer.pointCircularPool = new GPointCircularPool(40);
        }

        public void jfields_AllMotionRecognizer()
        {
            this.logUtil = LogUtil.getInstance();
            this.touchButtonProcessing = false;
        }
    

        public this()
        {
            this.jfields_AllMotionRecognizer();
        this.id = AllMotionRecognizer.index++;
        this.motionGestureRecognizer = new MotionGestureRecognizer(this.id);
        this.touchButtonRecognizer = new TouchButtonRecognizer();
        }
    

        public override void processStartMotionEvent(int32 x, int32 y, int32 deviceId, int32 modifiers)
        {
        if (this.touchButtonRecognizer.pressTouchButtonInput(x, y, deviceId))
        {
            this.touchButtonProcessing = true;
        }
        if (!(this.touchButtonProcessing))
        {
            CustomGPoint point = ((CustomGPoint)(Object)(AllMotionRecognizer.pointCircularPool.getNextInstance()));
            point.setX(x);
            point.setY(y);
            this.motionGestureRecognizer.processPressedMotionEvent(point, deviceId, modifiers);
        }
        }
    

        public override void processEndMotionEvent(int32 x, int32 y, int32 deviceId, int32 modifiers)
        {
        if (this.touchButtonRecognizer.releaseTouchButtonInput(x, y, deviceId))
        {
        }
        if (!(this.touchButtonProcessing))
        {
            CustomGPoint point = ((CustomGPoint)(Object)(AllMotionRecognizer.pointCircularPool.getNextInstance()));
            point.setX(x);
            point.setY(y);
            this.motionGestureRecognizer.processReleasedMotionEvent(point, deviceId, modifiers);
        }
        if (this.touchButtonProcessing)
        {
            this.touchButtonProcessing = false;
        }
        }
    

        public override void processDraggedMotionEvent(int32 x, int32 y, int32 deviceId, int32 modifiers)
        {
        if (this.touchButtonProcessing)
        {
            this.touchButtonRecognizer.pressTouchButtonInput(x, y, deviceId);
        }
        if (!(this.touchButtonProcessing))
        {
            CustomGPoint point = ((CustomGPoint)(Object)(AllMotionRecognizer.pointCircularPool.getNextInstance()));
            point.setX(x);
            point.setY(y);
            this.motionGestureRecognizer.processDraggedMotionEvent(point, deviceId, modifiers);
        }
        }
    

        public virtual void processMovedMotionEvent(int32 x, int32 y, int32 deviceId, int32 modifiers)
        {
        if ((x != this.lastX) || (y != this.lastY))
        {
            this.lastX = x;
            this.lastY = y;
            CustomGPoint point = ((CustomGPoint)(Object)(AllMotionRecognizer.pointCircularPool.getNextInstance()));
            point.setX(x);
            point.setY(y);
            this.motionGestureRecognizer.processMovedMotionEvent(point, deviceId, modifiers);
        }
        }
    

        public virtual void processScrolledMotionEvent(int32 x, int32 y, int32 deviceId, int32 modifiers)
        {
        CustomGPoint point = ((CustomGPoint)(Object)(AllMotionRecognizer.pointCircularPool.getNextInstance()));
        point.setX(x);
        point.setY(y);
        this.motionGestureRecognizer.processScrolledMotionEvent(point, deviceId, modifiers);
        }
    

        public MotionGestureRecognizer getMotionGestureRecognizer()
        {
        return this.motionGestureRecognizer;
        }
    }
}

