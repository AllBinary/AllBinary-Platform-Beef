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

    public class AllBinaryHTMLImageRotationAnimationFactory : BaseImageAnimationFactory
    {
        public int16 angleIncrement;
    

        public static AllBinaryHTMLImageRotationAnimationFactory createFactoryADXY(Image image, int32 width, int32 height, int32 dx, int32 dy, int16 angleIncrement, AnimationBehaviorFactory animationBehaviorFactory)
        {
        AllBinaryHTMLImageRotationAnimationFactory htmlImageRotationAnimationFactory = new AllBinaryHTMLImageRotationAnimationFactory(image, width, height, angleIncrement, animationBehaviorFactory);
        htmlImageRotationAnimationFactory.init(dx, dy);
        return htmlImageRotationAnimationFactory;
        }
    

        public this(Image image, int32 width, int32 height, int16 angleIncrement, AnimationBehaviorFactory animationBehaviorFactory) : base(image, PrimitiveIntUtil.getArrayInstance(), width, height, 0, 0, animationBehaviorFactory)
        {
        
        this.angleIncrement = angleIncrement;
        }
    

        public virtual void init(int32 dx, int32 dy)
        {
        this.animationFactoryInitializationVisitor.dx = dx;
        this.animationFactoryInitializationVisitor.dy = dy;
        this.animationFactoryInitializationVisitor.originalDx = dx;
        this.animationFactoryInitializationVisitor.originalDy = dy;
        }
    

        public override Animation getInstance(int32 instanceId)
        {
        Image scaledImage = this.animationFactoryImageScaleUtil.createImage(this.getImage(), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        Image copyOfScaledImage = ImageCopyUtil.getInstance().createImage(scaledImage);
        if ((this.animationFactoryInitializationVisitor.dx != 0) || (this.animationFactoryInitializationVisitor.dy != 0))
        {
            this.animationFactoryImageScaleUtil.processAdjust(this);
            return new AllBinaryAdjustedHTMLImageRotationAnimation(scaledImage, copyOfScaledImage, AngleInfo.getInstance(this.getAngleIncrement()), AngleFactory.getInstance().TOTAL_ANGLE, this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance());
        }
        else
        {
            return new AllBinaryHTMLImageRotationAnimation(scaledImage, copyOfScaledImage, AngleInfo.getInstance(this.angleIncrement), AngleFactory.getInstance().TOTAL_ANGLE, this.animationBehaviorFactory.getOrCreateInstance());
        }
        }
    

        public virtual int16 getAngleIncrement()
        {
        return this.angleIncrement;
        }
    }
}

