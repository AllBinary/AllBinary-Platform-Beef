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

    public class NullIndexedAnimationFactory : AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface
    {
        public Animation NULL_ANIMATION;
        public static IndexedAnimation[] NULL_INDEXED_ANIMATION_ARRAY;
        public static NullIndexedAnimationFactory NULL_INDEXED_ANIMATION_FACTORY;

        static this()
        {
            NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_ARRAY = new IndexedAnimation[0];
            NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_FACTORY = new NullIndexedAnimationFactory();
        }

        public void jfields_NullIndexedAnimationFactory()
        {
            this.NULL_ANIMATION = new NullIndexedAnimationInner();
        }
    

        public this()
        {
            this.jfields_NullIndexedAnimationFactory();
        }
    

        public static NullIndexedAnimationFactory getFactoryInstance()
        {
        return NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_FACTORY;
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

