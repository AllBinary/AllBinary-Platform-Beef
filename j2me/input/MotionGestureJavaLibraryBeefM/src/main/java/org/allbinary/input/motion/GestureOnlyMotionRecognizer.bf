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

    public class GestureOnlyMotionRecognizer : MotionRecognizer
    {
        public MotionGestureRecognizer motionGestureRecognizer;
        public int32 id;
        public static int32 index;
        public static GPointCircularPool pointCircularPool;

        static this()
        {
            GestureOnlyMotionRecognizer.index = 0;
            GestureOnlyMotionRecognizer.pointCircularPool = new GPointCircularPool(40);
        }
    

        public this()
        {
        this.id = GestureOnlyMotionRecognizer.index++;
        this.motionGestureRecognizer = new MotionGestureRecognizer(this.id);
        }
    

        public override void processStartMotionEvent(int32 x, int32 y, int32 deviceId, int32 modifiers)
        {
        CustomGPoint point = ((CustomGPoint)(Object)(GestureOnlyMotionRecognizer.pointCircularPool.getNextInstance()));
        point.setX(x);
        point.setY(y);
        this.motionGestureRecognizer.processPressedMotionEvent(point, deviceId, modifiers);
        }
    

        public override void processEndMotionEvent(int32 x, int32 y, int32 deviceId, int32 modifiers)
        {
        CustomGPoint point = ((CustomGPoint)(Object)(GestureOnlyMotionRecognizer.pointCircularPool.getNextInstance()));
        point.setX(x);
        point.setY(y);
        this.motionGestureRecognizer.processReleasedMotionEvent(point, deviceId, modifiers);
        }
    

        public override void processDraggedMotionEvent(int32 x, int32 y, int32 deviceId, int32 modifiers)
        {
        CustomGPoint point = ((CustomGPoint)(Object)(GestureOnlyMotionRecognizer.pointCircularPool.getNextInstance()));
        point.setX(x);
        point.setY(y);
        this.motionGestureRecognizer.processDraggedMotionEvent(point, deviceId, modifiers);
        }
    }
}

