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

    public class VectorExplosionAnimationFactory : ProceduralAnimationInterfaceFactoryInterface
    {
        public VectorExplosionGenerator vectorExplosionGenerator;
        public BasicColor basicColor;
        public AnimationBehaviorFactory animationBehaviorFactory;

        public void jfields_VectorExplosionAnimationFactory()
        {
            this.vectorExplosionGenerator = VectorExplosionGenerator.getInstance();
            this.basicColor = BasicColorFactory.getInstance().WHITE;
        }
    

        public this(BasicColor basicColor, AnimationBehaviorFactory animationBehaviorFactory)
        {
            this.jfields_VectorExplosionAnimationFactory();
        this.animationBehaviorFactory = animationBehaviorFactory;
        this.setBasicColorP(basicColor);
        }
    

        public virtual Animation getInstanceAnimation(Animation animationInterface)
        {
        VectorAnimationInterface vectorRotationAnimationInterface = ((VectorAnimationInterface)(Object)(animationInterface));
        int32 frame = vectorRotationAnimationInterface.getFrame();
        int32[][] framePoints = vectorRotationAnimationInterface.getPoints(frame);
        int32[][][] points = this.vectorExplosionGenerator.getInstance(framePoints, 6, this.vectorExplosionGenerator.ROTATION);
        return new VectorRotationAnimation(points, this.getBasicColorP(), this.animationBehaviorFactory.getOrCreateInstance());
        }
    

        public void setBasicColorP(BasicColor basicColor)
        {
        this.basicColor = basicColor;
        }
    

        public BasicColor getBasicColorP()
        {
        return this.basicColor;
        }
    }
}

