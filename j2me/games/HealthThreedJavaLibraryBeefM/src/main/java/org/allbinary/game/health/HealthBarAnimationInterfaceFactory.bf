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

    public class HealthBarAnimationInterfaceFactory : AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface
    {
    

        public this()
        {
        }
    

        public virtual HealthBarAnimation getInstanceByLocation(AllBinaryLayer layerInterface, int32 location)
        {
        return new HealthBarThreedAnimation(layerInterface, location);
        }
    

        public virtual Animation getInstance(int32 instanceId)
        {
        return null;
        }
    

        public virtual Animation getInstanceAnimation(Animation animationInterface)
        {
        return null;
        }
    

        public virtual void setInitialScale(ScaleProperties scaleProperties)
        {
        }
    }
}

