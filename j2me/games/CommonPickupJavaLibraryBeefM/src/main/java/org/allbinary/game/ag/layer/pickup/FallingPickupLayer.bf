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

    public class FallingPickupLayer : PickupLayer, TickableInterface
    {
        public const String NAME = "FallingPickupLayer";
    

        public this(RemoteInfo remoteInfo) : base(FallingPickupLayer.NAME, remoteInfo, 0, CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY, NullAnimationFactory.getFactoryInstance().getInstance(0), new Rectangle(PointFactory.getInstance().ZERO_ZERO, 0, 0), ViewPosition.getInstanceD())
        {
        
        }
    

        public override void processTick(AllBinaryLayerManager allBinaryLayerManager)
        {
        this.setPosition(this.x, this.y + 1, this.z);
        }
    

        public override bool implmentsTickableInterface()
        {
        return true;
        }
    }
}

