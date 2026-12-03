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

    public class IndependentVectorExplosionRotationAnimationFactory : ProceduralAnimationInterfaceFactoryInterface
    {
        public int32[][][] framePoints;
        public VectorInfo vectorInfo;
        public BasicColor basicColor;
        public VectorAnimationFactoryInterface vectorAnimationFactoryInterface;
        public VectorExplosionGenerator vectorExplosionGenerator;

        public void jfields_IndependentVectorExplosionRotationAnimationFactory()
        {
            this.framePoints = NullUtil.getInstance().NULL_INT_ARRAY_ARRAY_ARRAY;
            this.vectorExplosionGenerator = VectorExplosionGenerator.getInstance();
        }
    

        public this(VectorInfo vectorInfo, BasicColor basicColor, VectorAnimationFactoryInterface vectorAnimationFactoryInterface)
        {
            this.jfields_IndependentVectorExplosionRotationAnimationFactory();
        this.vectorInfo = vectorInfo;
        this.basicColor = basicColor;
        this.vectorAnimationFactoryInterface = vectorAnimationFactoryInterface;
        this.init();
        }
    

        public virtual void init()
        {
        this.framePoints = VectorRotationGenerator.getInstance().getInstance(this.vectorInfo);
        }
    

        public virtual Animation getInstanceAnimation(Animation animationInterface)
        {
        int32 frame = 0;
        if (animationInterface != null)
        {
            IndexedAnimation rotationAnimationInterface = ((IndexedAnimation)(Object)(animationInterface));
            frame = rotationAnimationInterface.getFrame();
        }
        int32[][][] points = this.vectorExplosionGenerator.getInstance(this.framePoints[frame], 6, this.vectorExplosionGenerator.ROTATION);
        return this.vectorAnimationFactoryInterface.getInstance(points, this.basicColor);
        }
    }
}

