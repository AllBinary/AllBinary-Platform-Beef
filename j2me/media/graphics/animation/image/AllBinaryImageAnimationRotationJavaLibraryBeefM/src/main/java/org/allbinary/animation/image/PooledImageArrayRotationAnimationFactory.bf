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

    public class PooledImageArrayRotationAnimationFactory : AnimationInterfaceFactoryInterface
    {
        public Object allBinaryImageRotationAnimationInfo;
        public AnimationBehaviorFactory animationBehaviorFactory;

        public void jfields_PooledImageArrayRotationAnimationFactory()
        {
            this.allBinaryImageRotationAnimationInfo = NullUtil.getInstance().NULL_OBJECT;
        }
    

        public static PooledImageArrayRotationAnimationFactory createFactory(Image image, AnimationBehaviorFactory animationBehaviorFactory)
        {
        int32 totalAngle = ((int32)(AngleFactory.getInstance().TOTAL_ANGLE));
        int32 angleIncrement = (totalAngle / GameConfigurationCentral.getInstance().getGameControlFidelity());
        return new PooledImageArrayRotationAnimationFactory(image, image.getWidth(), image.getHeight(), -(((image.getWidth() >> 2))), -(((image.getHeight() >> 2))), angleIncrement, animationBehaviorFactory);
        }
    

        public static PooledImageArrayRotationAnimationFactory createDXY(Image image, int32 dx, int32 dy, AnimationBehaviorFactory animationBehaviorFactory)
        {
        int32 totalAngle = ((int32)(AngleFactory.getInstance().TOTAL_ANGLE));
        int32 angleIncrement = (totalAngle / GameConfigurationCentral.getInstance().getGameControlFidelity());
        return new PooledImageArrayRotationAnimationFactory(image, image.getWidth(), image.getHeight(), dx, dy, angleIncrement, animationBehaviorFactory);
        }
    

        public this(Image image, int32 width, int32 height, int32 dx, int32 dy, int32 angleIncrement, AnimationBehaviorFactory animationBehaviorFactory)
        {
            this.jfields_PooledImageArrayRotationAnimationFactory();
        this.animationBehaviorFactory = animationBehaviorFactory;
        int32 totalAngle = ((int32)(AngleFactory.getInstance().TOTAL_ANGLE));
        Image[] imageArray = ImageToRotationImageArrayUtil.getInstance().generate(image, angleIncrement, totalAngle);
        this.allBinaryImageRotationAnimationInfo = new ImageArrayRotationAnimationInfo(imageArray, angleIncrement, totalAngle, dx, dy);
        }
    

        public virtual Animation getInstance(int32 instanceId)
        {
        return AdjustedImageArrayRotationAnimation.createAdjustedImageArrayRotationAnimationInfo(this.allBinaryImageRotationAnimationInfo, this.animationBehaviorFactory.getOrCreateInstance());
        }
    

        public virtual void setInitialScale(ScaleProperties scaleProperties)
        {
        }
    }
}

