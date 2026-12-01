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

    public class NullAnimationFactory : AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface
    {
        public Animation NULL_ANIMATION;
        public Animation[] EMPTY_ARRAY;
        public static NullAnimationFactory NULL_NOT_FOR_USE_ANIMATION_FACTORY;
        public static NullAnimationFactory NULL_ANIMATION_FACTORY;

        static this()
        {
            NullAnimationFactory.NULL_NOT_FOR_USE_ANIMATION_FACTORY = new NullAnimationFactory();
            NullAnimationFactory.NULL_ANIMATION_FACTORY = new NullAnimationFactory();
        }

        public void jfields_NullAnimationFactory()
        {
            this.NULL_ANIMATION = new NullAnimationFactory_jAnon1(this);
            this.EMPTY_ARRAY = new Animation[0];
        }
    

        public this()
        {
            this.jfields_NullAnimationFactory();
        }
    

        public static NullAnimationFactory getFactoryInstance()
        {
        return NullAnimationFactory.NULL_ANIMATION_FACTORY;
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

    public class NullAnimationFactory_jAnon1 : Animation
    {
        public NullAnimationFactory jouter;

        public this(NullAnimationFactory jouter) : base()
        {
            this.jouter = jouter;
        }

        public override void paintXY(Graphics graphics, int32 x, int32 y)
        {
        }
    }
}

