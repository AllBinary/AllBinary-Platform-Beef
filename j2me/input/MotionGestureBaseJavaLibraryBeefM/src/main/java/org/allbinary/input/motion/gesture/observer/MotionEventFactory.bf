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

    public class MotionEventFactory : AllBinaryEventObjectFactoryInterface
    {
        public Object source;
        public int32 id;
        public static int32 index;

        static this()
        {
            MotionEventFactory.index = 0;
        }
    

        public this(Object source, int32 id)
        {
        this.source = source;
        this.id = id;
        MotionEventFactory.index = TouchMotionGestureFactory.getInstance().LAST_MOTION.getId();
        }
    

        public virtual AllBinaryEventObject getInstance()
        {
        InputFactory inputFactory = InputFactory.getInstance();
        Input input = inputFactory.getInstanceById(MotionEventFactory.index++);
        if (JR.same(input, inputFactory.NO_INPUT))
        {
            return new MotionGestureEvent(this.source, this.id, ((MotionGestureInput)(Object)(TouchMotionGestureFactory.getInstance().NO_MOTION)));
        }
        else
        {
            return new MotionGestureEvent(this.source, this.id, ((MotionGestureInput)(Object)(input)));
        }
        }
    }
}

