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

    public class AllBinaryAndroidImageRotationAnimationFactory : BaseImageAnimationFactory
    {
        public int16 angleIncrement;
        public bool resizeCanvasForRotation;
    

        public static AllBinaryAndroidImageRotationAnimationFactory createFactory(Image image, int32 width, int32 height, AnimationBehaviorFactory animationBehaviorFactory)
        {
        return new AllBinaryAndroidImageRotationAnimationFactory(image, width, height, ((int16)((AngleFactory.getInstance().TOTAL_ANGLE / GameConfigurationCentral.getInstance().getGameControlFidelity()))), animationBehaviorFactory, false);
        }
    

        public static AllBinaryAndroidImageRotationAnimationFactory createFactoryA(Image image, int32 width, int32 height, int16 angleIncrement, AnimationBehaviorFactory animationBehaviorFactory)
        {
        return new AllBinaryAndroidImageRotationAnimationFactory(image, width, height, angleIncrement, animationBehaviorFactory, false);
        }
    

        public static AllBinaryAndroidImageRotationAnimationFactory createFactoryU(Image image, AnimationBehaviorFactory animationBehaviorFactory)
        {
        AllBinaryAndroidImageRotationAnimationFactory androidImageRotationAnimationFactory = new AllBinaryAndroidImageRotationAnimationFactory(image, image.getWidth(), image.getHeight(), ((int16)((AngleFactory.getInstance().TOTAL_ANGLE / GameConfigurationCentral.getInstance().getGameControlFidelity()))), animationBehaviorFactory, false);
        androidImageRotationAnimationFactory.init(-(((image.getWidth() >> 2))), -(((image.getHeight() >> 2))));
        return androidImageRotationAnimationFactory;
        }
    

        public static AllBinaryAndroidImageRotationAnimationFactory createFactoryDXYU(Image image, int32 dx, int32 dy, AnimationBehaviorFactory animationBehaviorFactory)
        {
        AllBinaryAndroidImageRotationAnimationFactory androidImageRotationAnimationFactory = new AllBinaryAndroidImageRotationAnimationFactory(image, image.getWidth(), image.getHeight(), ((int16)((AngleFactory.getInstance().TOTAL_ANGLE / GameConfigurationCentral.getInstance().getGameControlFidelity()))), animationBehaviorFactory, false);
        androidImageRotationAnimationFactory.init(dx, dy);
        return androidImageRotationAnimationFactory;
        }
    

        public static AllBinaryAndroidImageRotationAnimationFactory createFactoryADXY(Image image, int32 width, int32 height, int32 dx, int32 dy, int16 angleIncrement, AnimationBehaviorFactory animationBehaviorFactory, bool resizeCanvasForRotation)
        {
        AllBinaryAndroidImageRotationAnimationFactory androidImageRotationAnimationFactory = new AllBinaryAndroidImageRotationAnimationFactory(image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation);
        androidImageRotationAnimationFactory.init(dx, dy);
        return androidImageRotationAnimationFactory;
        }
    

        public virtual void init(int32 dx, int32 dy)
        {
        this.animationFactoryInitializationVisitor.dx = dx;
        this.animationFactoryInitializationVisitor.dy = dy;
        this.animationFactoryInitializationVisitor.originalDx = dx;
        this.animationFactoryInitializationVisitor.originalDy = dy;
        }
    

        public this(Image image, int32 width, int32 height, int16 angleIncrement, AnimationBehaviorFactory animationBehaviorFactory, bool resizeCanvasForRotation) : base(image, PrimitiveIntUtil.getArrayInstance(), width, height, 0, 0, animationBehaviorFactory)
        {
        
        this.angleIncrement = angleIncrement;
        this.resizeCanvasForRotation = resizeCanvasForRotation;
        }
    

        public Image getCanvasImage()
        {
        Features features = Features.getInstance();
        if (this.resizeCanvasForRotation && (!(features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL))))
        {
            return ImageCopyUtil.getInstance().createImageScale(this.getImage(), 1.44f, false);
        }
        else
        {
            return this.getImage();
        }
        }
    

        public override Animation getInstance(int32 instanceId)
        {
        Image canvasImage = this.getCanvasImage();
        Image scaledImage = this.animationFactoryImageScaleUtil.createImage(canvasImage, this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        Image copyOfScaledImage = ImageCopyUtil.getInstance().createImage(scaledImage);
        if ((this.animationFactoryInitializationVisitor.dx != 0) || (this.animationFactoryInitializationVisitor.dy != 0))
        {
            this.animationFactoryImageScaleUtil.processAdjust(this);
            return new AllBinaryAdjustedAndroidImageRotationAnimation(scaledImage, copyOfScaledImage, AngleInfo.getInstance(this.angleIncrement), AngleFactory.getInstance().TOTAL_ANGLE, this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance());
        }
        else
        {
            return new AllBinaryFlickerAndroidImageRotationAnimation(scaledImage, copyOfScaledImage, AngleInfo.getInstance(this.angleIncrement), AngleFactory.getInstance().TOTAL_ANGLE, this.animationBehaviorFactory.getOrCreateInstance());
        }
        }
    }
}

