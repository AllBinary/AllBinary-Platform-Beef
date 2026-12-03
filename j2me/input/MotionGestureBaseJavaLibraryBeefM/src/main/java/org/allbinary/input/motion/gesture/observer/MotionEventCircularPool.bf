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

    public class MotionEventCircularPool
    {
        public int32 MIN;
        public AllBinaryEventCircularPool eventPool;

        public void jfields_MotionEventCircularPool()
        {
            this.MIN = TouchMotionGestureFactory.getInstance().LAST_MOTION.getId();
            this.eventPool = new AllBinaryEventCircularPool((InputFactory.getInstance().MAX - 1) - this.MIN);
        }
    

        public static MotionEventCircularPool createPool(int32 id)
        {
        return new MotionEventCircularPool(id);
        }
    

        public this(int32 id)
        {
            this.jfields_MotionEventCircularPool();
        this.eventPool.initAllBinaryEventCircularPool(new MotionEventFactory(this.eventPool, id));
        }
    

        public virtual MotionGestureEvent getInstance(MotionGestureInput motionGestureInput)
        {
        return ((MotionGestureEvent)(Object)(this.eventPool.getInstance(motionGestureInput.getId() - this.MIN)));
        }
    }
}

