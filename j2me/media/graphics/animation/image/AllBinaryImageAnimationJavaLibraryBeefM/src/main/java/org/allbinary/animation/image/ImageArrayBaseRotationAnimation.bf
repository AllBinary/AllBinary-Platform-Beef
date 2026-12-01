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

    public class ImageArrayBaseRotationAnimation : RotationAnimation
    {
        public ImageModifierUtil imageModifierUtil;
        public Image[] originalImageArray;
        public Image[] imageArray;
        public Image currentImage;
        public int32 totalFrames;
        public int32 anchor;

        public void jfields_ImageArrayBaseRotationAnimation()
        {
            this.imageModifierUtil = ImageModifierUtil.getInstanceOrCreate();
            this.imageArray = NullImage.NULL_IMAGE_ARRAY;
            this.anchor = Anchor.TOP_LEFT;
        }
    

        public this(Image[] originalImageArray, AngleInfo angleInfo, AnimationBehavior animationBehavior) : base(angleInfo, CircularIndexUtil.createInstance(360 / angleInfo.getAngleIncrementInfo().getAngleIncrement()), animationBehavior)
        {
            this.jfields_ImageArrayBaseRotationAnimation();
        
        this.originalImageArray = originalImageArray;
        this.setImageArray(this.imageModifierUtil.getImageArray(originalImageArray));
        this.currentImage = this.imageArray[this.circularIndexUtil.getIndex()];
        }
    

        public override int32 getAnimationSize()
        {
        return this.getSize();
        }
    

        public override void setAlpha(int32 alpha)
        {
        if (this.alphaP != alpha)
        {
            base.setAlpha(alpha);
            this.imageModifierUtil.reset();
            int32 index = this.circularIndexUtil.getIndex();
            this.imageModifierUtil.setAlpha(this.originalImageArray[index], this.imageArray[index], index, this.alphaP);
        }
        }
    

        public override void nextRotation()
        {
        base.nextRotation();
        int32 index = this.circularIndexUtil.getIndex();
        this.imageModifierUtil.setAlpha(this.originalImageArray[index], this.imageArray[index], index, this.alphaP);
        this.currentImage = this.imageArray[index];
        }
    

        public override void previousRotation()
        {
        base.previousRotation();
        int32 index = this.circularIndexUtil.getIndex();
        this.imageModifierUtil.setAlpha(this.originalImageArray[index], this.imageArray[index], index, this.alphaP);
        this.currentImage = this.imageArray[index];
        }
    

        public override void setFrame(int32 index2)
        {
        base.setFrame(index2);
        int32 index = this.circularIndexUtil.getIndex();
        this.imageModifierUtil.setAlpha(this.originalImageArray[index], this.imageArray[index], index, this.alphaP);
        this.currentImage = this.imageArray[index];
        }
    

        public override void setSequence(int32[] sequence)
        {
        }
    

        public override int32[] getSequence()
        {
        return PrimitiveIntUtil.getArrayInstance();
        }
    

        public virtual void setImageArray(Image[] imageArray)
        {
        this.imageArray = imageArray;
        this.totalFrames = ((int32)imageArray.Count);
        this.circularIndexUtil = CircularIndexUtil.createInstance(this.totalFrames);
        }
    

        public override void paintXY(Graphics graphics, int32 x, int32 y)
        {
        graphics.drawImage(this.currentImage, x, y, this.anchor);
        }
    

        public virtual void close()
        {
        DisposalUtil disposalUtil = DisposalUtil.getInstance();
        int32 size2 = ((int32)this.imageArray.Count);
        for (int32 index = 0; index < size2; index++)
        {
            disposalUtil.disposeImage(this.imageArray[index]);
        }
        int32 size = ((int32)this.originalImageArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            disposalUtil.disposeImage(this.originalImageArray[index]);
        }
        disposalUtil.disposeImage(this.currentImage);
        }
    

        public virtual void finalize()
        {
        DisposalUtil disposalUtil = DisposalUtil.getInstance();
        int32 size2 = ((int32)this.imageArray.Count);
        for (int32 index = 0; index < size2; index++)
        {
            disposalUtil.disposeImage(this.imageArray[index]);
        }
        int32 size = ((int32)this.originalImageArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            disposalUtil.disposeImage(this.originalImageArray[index]);
        }
        disposalUtil.disposeImage(this.currentImage);
        }
    }
}

