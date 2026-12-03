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

    public class TrackingEventCircularStaticPool
    {
        public AllBinaryEventCircularPool EVENT_POOL;
        public static TrackingEventCircularStaticPool instance;

        static this()
        {
            TrackingEventCircularStaticPool.instance = new TrackingEventCircularStaticPool();
        }

        public this()
        {
            this.jfields_TrackingEventCircularStaticPool();
        }

        public void jfields_TrackingEventCircularStaticPool()
        {
            this.EVENT_POOL = new AllBinaryEventCircularPool(20);
        }
    

        public static TrackingEventCircularStaticPool getInstance()
        {
        return TrackingEventCircularStaticPool.instance;
        }
    

        public virtual void init()
        {
        this.EVENT_POOL.initAllBinaryEventCircularPool(new TrackingEventFactory());
        }
    

        public virtual TrackingEvent getNextInstance(AllBinaryLayer layerInterface)
        {
        TrackingEvent trackingEvent = ((TrackingEvent)(Object)(this.EVENT_POOL.getNextInstance()));
        trackingEvent.setLayerInterfaceForCircularStaticPool(layerInterface);
        return trackingEvent;
        }
    }
}

