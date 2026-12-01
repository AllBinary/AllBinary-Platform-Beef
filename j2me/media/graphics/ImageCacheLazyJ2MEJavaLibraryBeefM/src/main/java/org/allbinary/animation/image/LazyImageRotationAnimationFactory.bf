// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class LazyImageRotationAnimationFactory : AnimationInterfaceFactoryInterface
    {
        public int32 layoutIndex;
        public BaseImageAnimationFactory animationInterfaceFactoryInterface;
        public ScaleProperties scaleProperties;

        public void jfields_LazyImageRotationAnimationFactory()
        {
            this.scaleProperties = ScaleProperties.instance;
        }
    

        public this(int32 layoutIndex, int32 associatedLazyAnimationId, BaseImageAnimationFactory animationInterfaceFactoryInterface)
        {
            this.jfields_LazyImageRotationAnimationFactory();
        this.layoutIndex = layoutIndex;
        this.animationInterfaceFactoryInterface = animationInterfaceFactoryInterface;
        ImageCacheFactory.getInstance().hasAnyLazyAnimationFactories = true;
        if (JR.same(this.animationInterfaceFactoryInterface.animationBehaviorFactory, AnimationBehaviorFactory.getInstance()))
        {
            ForcedLogUtil.log("Using default AnimationBehaviorFactory with IndexedAnimationFactory", this);
        }
        }
    

        public virtual Animation getInstance(int32 instanceId)
        {
        if (this.animationInterfaceFactoryInterface.getImage().isReady())
        {
            this.animationInterfaceFactoryInterface.setInitialScale(this.scaleProperties);
            return this.animationInterfaceFactoryInterface.getInstance(instanceId);
        }
        else
        {
            return new LazyImageRotationAnimation(this.layoutIndex, instanceId, this.scaleProperties, this.animationInterfaceFactoryInterface, this.animationInterfaceFactoryInterface.animationBehaviorFactory.getOrCreateInstance());
        }
        }
    

        public virtual void setInitialScale(ScaleProperties scaleProperties)
        {
        this.scaleProperties = scaleProperties;
        }
    }
}

