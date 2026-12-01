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

    public class HealPickedUpLayerInterfaceFactory : PickedUpLayerInterfaceFactory, PickupProcessorInterface
    {
        public HealLayerCircularStaticPool pool;
        public static PickedUpLayerInterfaceFactoryInterface pickedUpLayerInterfaceFactoryInterface;

        static this()
        {
            HealPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface = CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY;
        }

        public void jfields_HealPickedUpLayerInterfaceFactory()
        {
            this.pool = new HealLayerCircularStaticPool(new HealLayerFactory(), 1);
        }
    

        public static void init()
        {
        HealPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface = new HealPickedUpLayerInterfaceFactory();
        }
    

        public this() : base(PickedUpLayerTypeFactory.getInstance().HEAL, IconLayerFactory.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(HealthResources.getInstance().RESOURCE).getInstance(0), 10, 10), FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(HealthResources.getInstance().RESOURCE).getInstance(0))
        {
            this.jfields_HealPickedUpLayerInterfaceFactory();
        
        }
    

        public virtual int32 getTotal()
        {
        return 1;
        }
    

        public static PickedUpLayerInterfaceFactoryInterface getInstance()
        {
        return HealPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface;
        }
    

        public virtual void process(AllBinaryLayer sourceLayerInterface)
        {
        this.pool.visit(sourceLayerInterface);
        }
    }
}

