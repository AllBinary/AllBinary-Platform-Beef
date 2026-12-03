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

    public class PickupLayerCircularStaticPool : AllBinaryLayerCircularPool
    {
        public static PickupLayerCircularStaticPool SINGLETON;

        static this()
        {
            PickupLayerCircularStaticPool.SINGLETON = new PickupLayerCircularStaticPool();
        }
    

        public this()
        {
        }
    

        public static PickupLayerCircularStaticPool getInstance()
        {
        return PickupLayerCircularStaticPool.SINGLETON;
        }
    

        public virtual PickedUpLayerInterface getInstanceXYZ(PickedUpLayerInterfaceFactoryInterface pickedUpLayerInterfaceFactoryInterface, int32 x, int32 y, int32 z)
        {
        PickupLayer pickupLayer = ((PickupLayer)(Object)(this.getNextInstance()));
        pickupLayer.initXYZ(x, y, z);
        pickupLayer.init(pickedUpLayerInterfaceFactoryInterface, pickedUpLayerInterfaceFactoryInterface.getAnimationInterface());
        return pickupLayer;
        }
    }
}

