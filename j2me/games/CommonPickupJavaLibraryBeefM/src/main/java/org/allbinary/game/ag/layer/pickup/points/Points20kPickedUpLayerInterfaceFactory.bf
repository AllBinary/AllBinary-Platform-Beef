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

    public class Points20kPickedUpLayerInterfaceFactory : PickedUpLayerInterfaceFactory, PickupProcessorInterface
    {
        public PointsLayerCircularStaticPool pool;
        public static PickedUpLayerInterfaceFactoryInterface pickedUpLayerInterfaceFactoryInterface;

        static this()
        {
            Points20kPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface = CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY;
        }

        public void jfields_Points20kPickedUpLayerInterfaceFactory()
        {
            this.pool = new PointsLayerCircularStaticPool(new PointsLayerFactory(GameConfigurationUtil.getInstance().getCompetitionValue() * 20000), 1);
        }
    

        public static void init()
        {
        Points20kPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface = new Points20kPickedUpLayerInterfaceFactory();
        }
    

        public this() : base(PickedUpLayerTypeFactory.getInstance().POINTS, IconLayerFactory.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(PointsResources.getInstance().RESOURCE_2).getInstance(0), 10, 10), FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(PointsResources.getInstance().RESOURCE_2).getInstance(0))
        {
            this.jfields_Points20kPickedUpLayerInterfaceFactory();
        
        }
    

        public virtual int32 getTotal()
        {
        return 1;
        }
    

        public static PickedUpLayerInterfaceFactoryInterface getInstance()
        {
        return Points20kPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface;
        }
    

        public virtual void process(AllBinaryLayer sourceLayerInterface)
        {
        this.pool.visit(sourceLayerInterface);
        }
    }
}

