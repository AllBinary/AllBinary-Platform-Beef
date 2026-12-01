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

    public class AllBinaryFlickerAndroidImageRotationAnimationFactory : AnimationInterfaceFactoryInterface
    {
        public Image image;
        public int16 angleIncrement;
        public AnimationBehaviorFactory animationBehaviorFactory;

        public void jfields_AllBinaryFlickerAndroidImageRotationAnimationFactory()
        {
            this.image = NullImage.NULL_IMAGE;
        }
    

        public this(Image image, int32 width, int32 height, int16 angleIncrement, AnimationBehaviorFactory animationBehaviorFactory)
        {
            this.jfields_AllBinaryFlickerAndroidImageRotationAnimationFactory();
        this.setImage(image);
        this.angleIncrement = angleIncrement;
        this.animationBehaviorFactory = animationBehaviorFactory;
        }
    

        public virtual Animation getInstance(int32 instanceId)
        {
        Image image = ImageCopyUtil.getInstance().createImage(this.getImage());
        return new AllBinaryFlickerAndroidImageRotationAnimation(this.getImage(), image, AngleInfo.getInstance(this.angleIncrement), AngleFactory.getInstance().TOTAL_ANGLE, this.animationBehaviorFactory.getOrCreateInstance());
        }
    

        public virtual int16 getAngleIncrement()
        {
        return this.angleIncrement;
        }
    

        public virtual void setImage(Image image)
        {
        this.image = image;
        }
    

        public virtual Image getImage()
        {
        return this.image;
        }
    

        public virtual void setInitialScale(ScaleProperties scaleProperties)
        {
        }
    }
}

