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

    public class RotationAnimationFactory : AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface
    {
        public int16 totalAngle;
        public int16 angleIncrement;
    

        public static RotationAnimationFactory createFactory()
        {
        int16 totalAngle = AngleFactory.getInstance().TOTAL_ANGLE;
        return new RotationAnimationFactory(totalAngle, ((int16)((totalAngle / GameConfigurationCentral.getInstance().getGameControlFidelity()))));
        }
    

        public this(int16 totalAngle, int16 angleIncrement)
        {
        this.totalAngle = totalAngle;
        this.angleIncrement = angleIncrement;
        }
    

        public virtual Animation getInstance(int32 instanceId)
        {
        return NullRotationAnimation.createTotalAngle(AngleInfo.getInstance(this.angleIncrement), this.totalAngle, AnimationBehavior.getInstance());
        }
    

        public virtual Animation getInstanceAnimation(Animation animationInterface)
        {
        return NullRotationAnimation.createTotalAngle(AngleInfo.getInstance(this.angleIncrement), this.totalAngle, AnimationBehavior.getInstance());
        }
    

        public virtual void setInitialScale(ScaleProperties scaleProperties)
        {
        }
    }
}

