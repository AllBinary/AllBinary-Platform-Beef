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

    public class AllBinaryJ2SEImageRotationAnimationFactory : BaseImageAnimationFactory
    {
        public int16 angleIncrementP;
        public bool resizeCanvasForRotation;
    

        public static AllBinaryJ2SEImageRotationAnimationFactory createDXY(Image image, int32 width, int32 height, int32 dx, int32 dy, int16 angleIncrement, AnimationBehaviorFactory animationBehaviorFactory, bool resizeCanvasForRotation)
        {
        AllBinaryJ2SEImageRotationAnimationFactory imageRotationAnimationFactory = new AllBinaryJ2SEImageRotationAnimationFactory(image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation);
        imageRotationAnimationFactory.animationFactoryInitializationVisitor.dx = dx;
        imageRotationAnimationFactory.animationFactoryInitializationVisitor.dy = dy;
        imageRotationAnimationFactory.animationFactoryInitializationVisitor.originalDx = dx;
        imageRotationAnimationFactory.animationFactoryInitializationVisitor.originalDy = dy;
        return imageRotationAnimationFactory;
        }
    

        public this(Image image, int32 width, int32 height, int16 angleIncrement, AnimationBehaviorFactory animationBehaviorFactory, bool resizeCanvasForRotation) : base(image, PrimitiveIntUtil.getArrayInstance(), width, height, 0, 0, animationBehaviorFactory)
        {
        
        this.angleIncrementP = angleIncrement;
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
        ImageCopyUtil imageCopyUtil = ImageCopyUtil.getInstance();
        Image canvasImage = this.getCanvasImage();
        Image scaledImage = this.animationFactoryImageScaleUtil.createImage(canvasImage, this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        OpenGLUtil openGLUtil = OpenGLUtil.getInstance();
        scaledImage = openGLUtil.addImage(scaledImage);
        Image copyOfScaledImage = imageCopyUtil.createImageForRotation(scaledImage);
        if ((this.animationFactoryInitializationVisitor.dx != 0) || (this.animationFactoryInitializationVisitor.dy != 0))
        {
            this.animationFactoryImageScaleUtil.processAdjust(this);
            return new AllBinaryAdjustedJ2SEImageRotationAnimation(scaledImage, copyOfScaledImage, AngleInfo.getInstance(this.angleIncrementP), AngleFactory.getInstance().TOTAL_ANGLE, this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance());
        }
        else
        {
            return new AllBinaryJ2SEImageRotationAnimation(scaledImage, copyOfScaledImage, AngleInfo.getInstance(this.angleIncrementP), AngleFactory.getInstance().TOTAL_ANGLE, this.animationBehaviorFactory.getOrCreateInstance());
        }
        }
    

        public virtual int16 getAngleIncrement()
        {
        return this.angleIncrementP;
        }
    }
}

