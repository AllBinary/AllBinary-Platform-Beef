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

    public class AllBinaryJ2SEImageRotationAnimation : ImageBaseRotationAnimation
    {
        public ImageRotationUtil imageRotationUtil;
        public ImageModifierUtil imageModifierUtil;
        public Image realOriginalImage;
        public Image[] originalImageArray;
        public Image[] twoImages;
        public Image imageToShow;
        public int32 bufferedImageIndex;
        public float lastScaleX;
        public float lastScaleY;
        public float scaleX;
        public float scaleY;
        public float maxScaleX;
        public float maxScaleY;
        public ModifierBaseProcessor alphaProcessor;
        public ModifierBaseProcessor setColorProcessor;
        public ModifierBaseProcessor changeColorProcessor;
        public ScaleBaseProcessor scaleProcessor;

        public void jfields_AllBinaryJ2SEImageRotationAnimation()
        {
            this.imageRotationUtil = ImageRotationUtil.getInstance();
            this.imageModifierUtil = ImageModifierUtil.getInstanceOrCreate();
            this.originalImageArray = new Image[1];
            this.twoImages = new Image[2];
            this.lastScaleX = 1.0f;
            this.lastScaleY = 1.0f;
            this.scaleX = 1.0f;
            this.scaleY = 1.0f;
            this.alphaProcessor = ModifierBaseProcessor.getInstance();
            this.setColorProcessor = ModifierBaseProcessor.getInstance();
            this.changeColorProcessor = ModifierBaseProcessor.getInstance();
            this.scaleProcessor = ScaleProcessor.getInstance();
        }
    

        public this(Image originalImage, Image image, AngleInfo angleInfo, int16 totalAngle, AnimationBehavior animationBehavior) : base(image, angleInfo, totalAngle, animationBehavior)
        {
            this.jfields_AllBinaryJ2SEImageRotationAnimation();
        
        this.realOriginalImage = originalImage;
        this.originalImageArray[0] = originalImage;
        this.imageToShow = image;
        this.twoImages[0] = image;
        this.twoImages[1] = ImageCopyUtil.getInstance().createImageForRotation(image);
        }
    

        public override void setBasicColorP(BasicColor basicColor)
        {
        bool changed = false;
        if ((this.getBasicColorP() == null) || (this.getBasicColorP().intValue() != basicColor.intValue()))
        {
            changed = true;
        }
        base.setBasicColorP(basicColor);
        if (changed)
        {
            this.setColorProcessor = SetColorProcessor.getInstance();
            this.updateImage();
        }
        }
    

        public override void changeBasicColor(BasicColor basicColor)
        {
        bool changed = false;
        if ((this.getChangeBasicColor() == null) || (this.getChangeBasicColor().intValue() != basicColor.intValue()))
        {
            changed = true;
        }
        base.changeBasicColor(basicColor);
        if (changed)
        {
            this.changeColorProcessor = ChangeColorProcessor.getInstance();
            this.updateImage();
        }
        }
    

        public override void setAlpha(int32 alpha)
        {
        bool changed = false;
        if (this.alphaP != alpha)
        {
            changed = true;
        }
        base.setAlpha(alpha);
        if (changed)
        {
            this.alphaProcessor = AlphaProcessor.getInstance();
            this.updateImage();
        }
        }
    

        public override void setScale(float scaleX, float scaleY)
        {
        this.scaleX = scaleX;
        this.scaleY = scaleY;
        if ((this.scaleX != this.lastScaleX) || (this.scaleY != this.lastScaleY))
        {
            this.scaleProcessor.update(this.realOriginalImage, this.originalImageArray, this.twoImages, this.bufferedImageIndex, this.scaleX, this.scaleY, this.maxScaleX, this.maxScaleY);
            this.updateImage();
        }
        this.lastScaleX = this.scaleX;
        this.lastScaleY = this.scaleY;
        }
    

        public override void setMaxScale(float maxScaleX, float maxScaleY)
        {
        this.maxScaleX = maxScaleX;
        this.maxScaleY = maxScaleY;
        this.scaleProcessor.update(this.realOriginalImage, this.originalImageArray, this.twoImages, this.bufferedImageIndex, this.scaleX, this.scaleY, this.maxScaleX, this.maxScaleY);
        this.updateImage();
        }
    

        public override void nextRotation()
        {
        base.nextRotation();
        this.updateImage();
        }
    

        public override void previousRotation()
        {
        base.previousRotation();
        this.updateImage();
        }
    

        public void updateImage()
        {
        this.imageRotationUtil.rotateImage(this.originalImageArray[0], this.twoImages[this.bufferedImageIndex], this.angleInfo.getAngle() + 90);
        this.alphaProcessor.updateAlpha(this.imageModifierUtil, NullImage.NULL_IMAGE, this.twoImages[this.bufferedImageIndex], 0, this.alphaP);
        this.setColorProcessor.updateColor(this.imageModifierUtil, NullImage.NULL_IMAGE, this.twoImages[this.bufferedImageIndex], 0, this.basicColor);
        this.changeColorProcessor.updateColor(this.imageModifierUtil, NullImage.NULL_IMAGE, this.twoImages[this.bufferedImageIndex], 0, this.changeBasicColorP);
        this.swap();
        }
    

        public override void setFrame(int32 index)
        {
        base.setFrame(index);
        this.updateImage();
        }
    

        public virtual void swap()
        {
        this.imageToShow = this.twoImages[this.bufferedImageIndex];
        if (this.bufferedImageIndex == 0)
        {
            this.bufferedImageIndex = 1;
        }
        else
        {
            this.bufferedImageIndex = 0;
        }
        }
    

        public override void paintXY(Graphics graphics, int32 x, int32 y)
        {
        graphics.drawImage(this.imageToShow, x, y, this.anchor);
        }
    

        public override void close()
        {
        base.close();
        DisposalUtil disposalUtil = DisposalUtil.getInstance();
        int32 size2 = ((int32)this.twoImages.Count);
        for (int32 index = 0; index < size2; index++)
        {
            disposalUtil.disposeImage(this.twoImages[index]);
        }
        int32 size = ((int32)this.originalImageArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            disposalUtil.disposeImage(this.originalImageArray[index]);
        }
        disposalUtil.disposeImage(this.realOriginalImage);
        disposalUtil.disposeImage(this.imageToShow);
        }
    

        public override void finalize()
        {
        base.finalize();
        DisposalUtil disposalUtil = DisposalUtil.getInstance();
        int32 size2 = ((int32)this.twoImages.Count);
        for (int32 index = 0; index < size2; index++)
        {
            disposalUtil.disposeImage(this.twoImages[index]);
        }
        int32 size = ((int32)this.originalImageArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            disposalUtil.disposeImage(this.originalImageArray[index]);
        }
        disposalUtil.disposeImage(this.realOriginalImage);
        disposalUtil.disposeImage(this.imageToShow);
        }
    }
}

