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

    public class DestroyEventCircularStaticPool
    {
        public AllBinaryEventCircularPool EVENT_POOL;
        public static DestroyEventCircularStaticPool instance;

        static this()
        {
            DestroyEventCircularStaticPool.instance = new DestroyEventCircularStaticPool();
        }

        public void jfields_DestroyEventCircularStaticPool()
        {
            this.EVENT_POOL = new AllBinaryEventCircularPool(20);
        }
    

        public static DestroyEventCircularStaticPool getInstance()
        {
        return DestroyEventCircularStaticPool.instance;
        }
    

        public this()
        {
            this.jfields_DestroyEventCircularStaticPool();
        }
    

        public virtual void init(AllBinaryGameCanvas combatGameCanvas)
        {
        this.EVENT_POOL.initAllBinaryEventCircularPool(new DestroyEventFactory(combatGameCanvas));
        }
    

        public virtual DestroyedEvent getInstanceForLayer(AllBinaryLayer layerInterface)
        {
        DestroyedEvent destroyedEvent = ((DestroyedEvent)(Object)(this.EVENT_POOL.getNextInstance()));
        destroyedEvent.setLayerInterfaceForCircularStaticPool(layerInterface);
        return destroyedEvent;
        }
    }
}

