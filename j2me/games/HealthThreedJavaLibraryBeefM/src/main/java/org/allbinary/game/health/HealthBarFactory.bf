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

    public class HealthBarFactory
    {

        public this()
        {
        }
    

        public virtual HealthBar getInstance(AllBinaryLayer layerInterface, Health healthInterface, int32 location, int32 direction)
        {
        if (OpenGLFeatureUtil.getInstance().isAnyThreed())
        {
            FeaturedAnimationInterfaceFactoryInterfaceFactory featuredAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance();
            HealthBarAnimationInterfaceFactory healthBarAnimationInterfaceFactory = ((HealthBarAnimationInterfaceFactory)(Object)(featuredAnimationInterfaceFactoryInterfaceFactory.get(Health.NAME)));
            return new HealthBar(layerInterface, healthInterface, healthBarAnimationInterfaceFactory.getInstanceByLocation(layerInterface, location), direction);
        }
        else
        {
            return new HealthBar(layerInterface, healthInterface, new HealthBarTwodAnimation(layerInterface, location), direction);
        }
        }
    }
}

