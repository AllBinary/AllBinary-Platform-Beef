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

    public class CompoundAnimationInterfaceFactory : AnimationInterfaceFactoryInterface
    {
        public AnimationInterfaceFactoryInterface[] basicAnimationInterfaceFactoryInterfaceArrayP;
        public AnimationBehaviorFactory animationBehaviorFactory;
    

        public this(AnimationInterfaceFactoryInterface[] basicAnimationInterfaceFactoryInterfaceArray, AnimationBehaviorFactory animationBehaviorFactory)
        {
        this.basicAnimationInterfaceFactoryInterfaceArrayP = basicAnimationInterfaceFactoryInterfaceArray;
        this.animationBehaviorFactory = animationBehaviorFactory;
        }
    

        public virtual Animation getInstance(int32 instanceId)
        {
        int32 size = ((int32)this.basicAnimationInterfaceFactoryInterfaceArrayP.Count);
        Animation[] animationInterfaceArray = this.createArray(size);
        for (int32 index = 0; index < size; index++)
        {
            animationInterfaceArray[index] = this.basicAnimationInterfaceFactoryInterfaceArrayP[index].getInstance(instanceId);
        }
        return this.createAnimation(animationInterfaceArray);
        }
    

        public virtual Animation[] createArray(int32 size)
        {
        return NullAnimationFactory.getFactoryInstance().EMPTY_ARRAY;
        }
    

        public virtual Animation createAnimation(Animation[] animationInterfaceArray)
        {
        return NullAnimationFactory.getFactoryInstance().getInstance(0);
        }
    

        public virtual AnimationInterfaceFactoryInterface[] getBasicAnimationInterfaceFactoryInterfaceArray()
        {
        return this.basicAnimationInterfaceFactoryInterfaceArrayP;
        }
    

        public virtual void setInitialScale(ScaleProperties scaleProperties)
        {
        int32 size = ((int32)this.basicAnimationInterfaceFactoryInterfaceArrayP.Count);
        for (int32 index = 0; index < size; index++)
        {
            this.basicAnimationInterfaceFactoryInterfaceArrayP[index].setInitialScale(scaleProperties);
        }
        }
    }
}

