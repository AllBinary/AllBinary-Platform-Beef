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

    public class VectorAnimationInterfaceFactory : AnimationInterfaceFactoryInterface
    {
        public int32[][][] currentPoints;
        public BasicColor basicColor;
        public AnimationBehaviorFactory animationBehaviorFactory;

        public void jfields_VectorAnimationInterfaceFactory()
        {
            this.basicColor = BasicColorFactory.getInstance().WHITE;
        }
    

        public this(int32[][][] currentPoints, BasicColor basicColor, AnimationBehaviorFactory animationBehaviorFactory)
        {
            this.jfields_VectorAnimationInterfaceFactory();
        this.currentPoints = currentPoints;
        this.setBasicColorP(basicColor);
        this.animationBehaviorFactory = animationBehaviorFactory;
        }
    

        public virtual Animation getInstance(int32 instanceId)
        {
        return new VectorAnimation(this.currentPoints, this.getBasicColorP(), this.animationBehaviorFactory.getOrCreateInstance());
        }
    

        public virtual void setBasicColorP(BasicColor basicColor)
        {
        this.basicColor = basicColor;
        }
    

        public virtual BasicColor getBasicColorP()
        {
        return this.basicColor;
        }
    

        public virtual void setInitialScale(ScaleProperties scaleProperties)
        {
        }
    }
}

