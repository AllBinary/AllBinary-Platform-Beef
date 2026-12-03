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

    public class SimultaneousCompoundIndexAnimationInterfaceFactory : AnimationInterfaceFactoryInterface
    {
        public AnimationInterfaceFactoryInterface[] basicAnimationInterfaceFactoryInterfaceArray;
        public AnimationBehaviorFactory animationBehaviorFactory;
    

        public this(AnimationInterfaceFactoryInterface[] basicAnimationInterfaceFactoryInterfaceArray, AnimationBehaviorFactory animationBehaviorFactory)
        {
        this.basicAnimationInterfaceFactoryInterfaceArray = basicAnimationInterfaceFactoryInterfaceArray;
        this.animationBehaviorFactory = animationBehaviorFactory;
        }
    

        public virtual Animation getInstance(int32 instanceId)
        {
        int32 size = ((int32)this.basicAnimationInterfaceFactoryInterfaceArray.Count);
        IndexedAnimation[] animationInterfaceArray = new IndexedAnimation[size];
        for (int32 index = 0; index < size; index++)
        {
            animationInterfaceArray[index] = ((IndexedAnimation)(Object)(this.basicAnimationInterfaceFactoryInterfaceArray[index].getInstance(instanceId)));
        }
        return this.getOrCreate(animationInterfaceArray);
        }
    

        public virtual Animation getOrCreate(IndexedAnimation[] animationInterfaceArray)
        {
        return new SimultaneousCompoundIndexAnimation(animationInterfaceArray, this.animationBehaviorFactory.getOrCreateInstance());
        }
    

        public virtual AnimationInterfaceFactoryInterface[] getBasicAnimationInterfaceFactoryInterfaceArray()
        {
        return this.basicAnimationInterfaceFactoryInterfaceArray;
        }
    

        public virtual void setInitialScale(ScaleProperties scaleProperties)
        {
        }
    }
}

