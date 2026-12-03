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

    public class TrackballMotionGestureFactory
    {
        public MotionGestureInput LEFT;
        public MotionGestureInput RIGHT;
        public MotionGestureInput UP;
        public MotionGestureInput DOWN;
        public static Object instance;

        static this()
        {
            TrackballMotionGestureFactory.instance = NullUtil.getInstance().NULL_OBJECT;
        }
    

        public static TrackballMotionGestureFactory getInstance()
        {
        if (JR.same(TrackballMotionGestureFactory.instance, NullUtil.getInstance().NULL_OBJECT))
        {
            TrackballMotionGestureFactory.instance = new TrackballMotionGestureFactory();
        }
        return ((TrackballMotionGestureFactory)(Object)(TrackballMotionGestureFactory.instance));
        }
    

        public this()
        {
        int32 MAX = InputFactory.getInstance().MAX;
        this.LEFT = new MotionGestureInput(MAX - 26, "L Trackball");
        this.RIGHT = new MotionGestureInput(MAX - 27, "R Trackball");
        this.UP = new MotionGestureInput(MAX - 28, "Up Trackball");
        this.DOWN = new MotionGestureInput(MAX - 29, "D Trackball");
        }
    }
}

