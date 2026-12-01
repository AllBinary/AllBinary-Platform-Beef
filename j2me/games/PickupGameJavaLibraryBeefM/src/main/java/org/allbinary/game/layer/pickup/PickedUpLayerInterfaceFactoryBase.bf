// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

    public class PickedUpLayerInterfaceFactoryBase : PickedUpLayerInterfaceFactoryInterface
    {
        public static PickedUpLayerInterfaceFactoryBase NULL_PICKED_UP_LAYER_FACTORY_BASE;

        static this()
        {
            PickedUpLayerInterfaceFactoryBase.NULL_PICKED_UP_LAYER_FACTORY_BASE = new PickedUpLayerInterfaceFactoryBase();
        }

        public this()
        {
        }
    

        public virtual AllBinaryLayer getIconLayer()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual Animation getAnimationInterface()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual PickedUpLayerType getPickedUpLayerType()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    }
}

