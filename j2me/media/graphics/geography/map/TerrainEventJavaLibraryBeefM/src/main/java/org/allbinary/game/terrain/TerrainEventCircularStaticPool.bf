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

    public class TerrainEventCircularStaticPool
    {
        public AllBinaryEventCircularPool EVENT_POOL;
        public static TerrainEventCircularStaticPool instance;

        static this()
        {
            TerrainEventCircularStaticPool.instance = new TerrainEventCircularStaticPool();
        }

        public this()
        {
            this.jfields_TerrainEventCircularStaticPool();
        }

        public void jfields_TerrainEventCircularStaticPool()
        {
            this.EVENT_POOL = new AllBinaryEventCircularPool(20);
        }
    

        public static TerrainEventCircularStaticPool getInstance()
        {
        return TerrainEventCircularStaticPool.instance;
        }
    

        public virtual void init()
        {
        this.EVENT_POOL.initAllBinaryEventCircularPool(new TerrainEventFactory());
        }
    

        public virtual TerrainEvent getNext(BasicTerrainInfo basicTerrainInfo)
        {
        TerrainEvent trackingEvent = ((TerrainEvent)(Object)(this.EVENT_POOL.getNextInstance()));
        trackingEvent.setBasicTerrainInfoForCircularStaticPool(basicTerrainInfo);
        return trackingEvent;
        }
    }
}

