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

    public class AllBinaryNoFlickerAndroidImageRotationAnimation : ImageBaseRotationAnimation
    {
        public ImageModifierUtil imageModifierUtil;
        public AndroidImageUtil androidImageUtil;
        public Matrix matrix;
        public int32 halfWidth;
        public int32 halfHeight;
        public int16 increment;
        public Image originalImage;
        public Image[] twoImages;
        public Image imageToShow;
        public int32 bufferedImageIndex;

        public void jfields_AllBinaryNoFlickerAndroidImageRotationAnimation()
        {
            this.imageModifierUtil = ImageModifierUtil.getInstanceOrCreate();
            this.androidImageUtil = AndroidImageUtil.getInstance();
            this.matrix = new Matrix();
            this.twoImages = new Image[2];
        }
    

        public this(Image originalImage, Image image, AngleInfo angleInfo, int16 totalAngle, AnimationBehavior animationBehavior) : base(image, angleInfo, totalAngle, animationBehavior)
        {
            this.jfields_AllBinaryNoFlickerAndroidImageRotationAnimation();
        
        this.originalImage = originalImage;
        this.halfWidth = (image.getWidth() >> 1);
        this.halfHeight = (image.getHeight() >> 1);
        this.increment = (this.angleInfo.getAngleIncrementInfo().getAngleIncrement());
        this.imageToShow = image;
        this.twoImages[0] = image;
        this.twoImages[1] = ImageCopyUtil.getInstance().createImage(image);
        }
    

        public override void setBasicColorP(BasicColor basicColor)
        {
        bool changed = false;
        if ((this.getBasicColorP() == null) || (this.getBasicColorP().intValue() != basicColor.intValue()))
        {
            this.imageModifierUtil.setColor(this.originalImage, this.imageToShow, 0, basicColor);
            changed = true;
        }
        base.setBasicColorP(basicColor);
        if (changed)
        {
            this.matrix.setRotate(0.0f, ((float)(this.halfWidth)), ((float)(this.halfHeight)));
            this.updateImage();
        }
        }
    

        public override void changeBasicColor(BasicColor basicColor)
        {
        this.setBasicColorP(basicColor);
        }
    

        public override void setAlpha(int32 alpha)
        {
        bool changed = false;
        if (this.alphaP != alpha)
        {
            changed = true;
        }
        base.setAlpha(alpha);
        this.imageModifierUtil.setAlpha(this.originalImage, this.imageToShow, 0, this.alphaP);
        if (changed)
        {
            this.matrix.setRotate(0.0f, ((float)(this.halfWidth)), ((float)(this.halfHeight)));
            this.updateImage();
        }
        }
    

        public override void nextRotation()
        {
        base.nextRotation();
        this.matrix.setRotate(((float)(this.increment)), ((float)(this.halfWidth)), ((float)(this.halfHeight)));
        this.updateImage();
        }
    

        public override void previousRotation()
        {
        base.previousRotation();
        this.matrix.setRotate(((float)(-((this.increment)))), ((float)(this.halfWidth)), ((float)(this.halfHeight)));
        this.updateImage();
        }
    

        public void updateImage()
        {
        this.androidImageUtil.rotate(this.twoImages[this.bufferedImageIndex], this.originalImage, this.matrix, this.imageModifierUtil.paint);
        this.swap();
        }
    

        public override void setFrame(int32 index)
        {
        int32 currentFrame = this.circularIndexUtil.getIndex();
        this.circularIndexUtil.setIndex(index);
        int32 newFrame = this.circularIndexUtil.getIndex();
        this.angleInfo.adjustAngle(newFrame);
        this.matrix.setRotate((((float)((newFrame - currentFrame)))) * this.increment, ((float)(this.halfWidth)), ((float)(this.halfHeight)));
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
    }
}

