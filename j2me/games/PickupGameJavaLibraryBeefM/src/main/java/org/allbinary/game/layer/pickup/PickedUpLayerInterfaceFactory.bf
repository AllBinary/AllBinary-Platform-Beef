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

    public class PickedUpLayerInterfaceFactory : PickedUpLayerInterfaceFactoryBase
    {
        public PickedUpLayerType pickedUpLayerType;
        public IconLayer iconLayer;
        public Animation animationInterface;
    

        public this(PickedUpLayerType pickeUpLayerType, IconLayer iconLayer, Animation animationInterface)
        {
        this.pickedUpLayerType = pickeUpLayerType;
        this.animationInterface = animationInterface;
        this.iconLayer = iconLayer;
        }
    

        public override AllBinaryLayer getIconLayer()
        {
        return this.iconLayer;
        }
    

        public override Animation getAnimationInterface()
        {
        return this.animationInterface;
        }
    

        public override PickedUpLayerType getPickedUpLayerType()
        {
        return this.pickedUpLayerType;
        }
    }
}

