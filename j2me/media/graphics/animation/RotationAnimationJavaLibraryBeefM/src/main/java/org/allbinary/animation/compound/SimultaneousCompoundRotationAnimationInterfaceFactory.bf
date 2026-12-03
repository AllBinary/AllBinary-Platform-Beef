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

    public class SimultaneousCompoundRotationAnimationInterfaceFactory : CompoundAnimationInterfaceFactory
    {
    

        public this(AnimationInterfaceFactoryInterface[] basicAnimationInterfaceFactoryInterfaceArray, AnimationBehaviorFactory animationBehaviorFactory) : base(basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory)
        {
        
        if (JR.same(animationBehaviorFactory, AnimationBehaviorFactory.getInstance()))
        {
            ForcedLogUtil.log("Using default AnimationBehaviorFactory with IndexedAnimationFactory", this);
        }
        }
    

        public override Animation[] createArray(int32 size)
        {
        return ((Animation[])(Object)(new RotationAnimation[size]));
        }
    

        public override Animation createAnimation(Animation[] animationInterfaceArray)
        {
        return new SimultaneousCompoundRotationAnimation(((RotationAnimation[])(Object)(animationInterfaceArray)), this.animationBehaviorFactory.getOrCreateInstance());
        }
    }
}

