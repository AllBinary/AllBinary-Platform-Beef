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

    public class NullRotationAnimationFactory : AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface
    {
        public RotationAnimation[] NULL_ROTATION_ANIMATION_ARRAY;
        public Animation NULL_ANIMATION;
        public static NullRotationAnimationFactory NULL_ROTATION_ANIMATION_FACTORY;

        static this()
        {
            NullRotationAnimationFactory.NULL_ROTATION_ANIMATION_FACTORY = new NullRotationAnimationFactory();
        }

        public void jfields_NullRotationAnimationFactory()
        {
            this.NULL_ROTATION_ANIMATION_ARRAY = new RotationAnimation[0];
            this.NULL_ANIMATION = new NullRotationAnimation2();
        }
    

        public this()
        {
            this.jfields_NullRotationAnimationFactory();
        }
    

        public static NullRotationAnimationFactory getFactoryInstance()
        {
        return NullRotationAnimationFactory.NULL_ROTATION_ANIMATION_FACTORY;
        }
    

        public virtual Animation getInstance(int32 instanceId)
        {
        return this.NULL_ANIMATION;
        }
    

        public virtual Animation getInstanceAnimation(Animation animationInterface)
        {
        return this.NULL_ANIMATION;
        }
    

        public virtual void setInitialScale(ScaleProperties scaleProperties)
        {
        }
    }
}

