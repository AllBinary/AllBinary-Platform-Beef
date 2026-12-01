// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2006 AllBinary 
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

    public class DecalAnimationInterfaceFactory
    {
        public static DecalAnimationInterfaceFactory instance;

        static this()
        {
            DecalAnimationInterfaceFactory.instance = new DecalAnimationInterfaceFactory();
        }

        public this()
        {
        }
    

        public static DecalAnimationInterfaceFactory getInstance()
        {
        return DecalAnimationInterfaceFactory.instance;
        }
    

        public virtual AnimationInterfaceFactoryInterface getAnimationFactory(BasicGameResources basicGameResources, BasicColor basicColor)
        {
        AnimationInterfaceFactoryInterface animationInterfaceFactoryInterface = null;
        if (JR.same(basicColor, BasicColorFactory.getInstance().RED))
        {
            animationInterfaceFactoryInterface = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(basicGameResources.RESOURCE);
        }
        else
        {
            animationInterfaceFactoryInterface = NullRotationAnimationFactory.getFactoryInstance();
        }
        return animationInterfaceFactoryInterface;
        }
    }
}

