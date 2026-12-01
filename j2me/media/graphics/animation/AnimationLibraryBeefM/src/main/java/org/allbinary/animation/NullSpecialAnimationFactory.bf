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

    public class NullSpecialAnimationFactory : AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface
    {
        public static NullSpecialAnimationFactory NULL_SPECIAL_ANIMATION_FACTORY;

        static this()
        {
            NullSpecialAnimationFactory.NULL_SPECIAL_ANIMATION_FACTORY = new NullSpecialAnimationFactory();
        }
    

        public this()
        {
        }
    

        public static NullSpecialAnimationFactory getFactoryInstance()
        {
        return NullSpecialAnimationFactory.NULL_SPECIAL_ANIMATION_FACTORY;
        }
    

        public virtual Animation getInstance(int32 instanceId)
        {
        return SpecialAnimation.getInstance();
        }
    

        public virtual Animation getInstanceAnimation(Animation animationInterface)
        {
        return SpecialAnimation.getInstance();
        }
    

        public virtual void setInitialScale(ScaleProperties scaleProperties)
        {
        }
    }
}

