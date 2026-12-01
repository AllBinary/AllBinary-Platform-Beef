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

    public class ImageCaptionIndexedAnimationFactory : AnimationInterfaceFactoryInterface
    {
        public AnimationFactoryImageScaleUtil animationFactoryImageScaleUtil;
        public AnimationFactorySpriteScaleUtil animationFactorySpriteScaleUtil;
        public Image captionImage;
        public Image spriteMovieImage;
        public int32 frameWidth;
        public int32 frameHeight;
        public int32 captionDx;
        public int32 captionDy;
        public int32 dx;
        public int32 dy;
        public int32 time;
        public Sound soundInterface;
        public ScaleProperties scaleProperties;
        public AnimationBehaviorFactory animationBehaviorFactory;

        public void jfields_ImageCaptionIndexedAnimationFactory()
        {
            this.animationFactoryImageScaleUtil = AnimationFactoryImageScaleUtil.getInstance();
            this.animationFactorySpriteScaleUtil = AnimationFactorySpriteScaleUtil.getInstance();
            this.scaleProperties = ScaleProperties.instance;
        }
    

        public this(Image captionImage, Image spriteMovieImage, Sound soundInterface, int32 frameWidth, int32 frameHeight, int32 captionDx, int32 captionDy, int32 dx, int32 dy, int32 time, AnimationBehaviorFactory animationBehaviorFactory)
        {
            this.jfields_ImageCaptionIndexedAnimationFactory();
        if (JR.same(animationBehaviorFactory, AnimationBehaviorFactory.getInstance()))
        {
            ForcedLogUtil.log("Using default AnimationBehaviorFactory with IndexedAnimationFactory", this);
        }
        this.captionImage = captionImage;
        this.spriteMovieImage = spriteMovieImage;
        this.frameWidth = frameWidth;
        this.frameHeight = frameHeight;
        this.captionDx = captionDx;
        this.captionDy = captionDy;
        this.dx = dx;
        this.dy = dy;
        this.time = time;
        this.soundInterface = soundInterface;
        this.animationBehaviorFactory = animationBehaviorFactory;
        }
    

        public virtual Animation getInstance(int32 instanceId)
        {
        Image scaledImage = this.animationFactoryImageScaleUtil.createImage(this.captionImage, this.captionImage.getWidth(), this.captionImage.getHeight(), this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        Animation animationInterface = new ImageAnimation(scaledImage, this.animationBehaviorFactory.getOrCreateInstance());
        Sprite sprite = this.animationFactorySpriteScaleUtil.createImage(this.spriteMovieImage, this.frameWidth, this.frameHeight, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        IndexedAnimation movieIndexedAnimationInterface = new SpriteIndexedAnimation(sprite, this.spriteMovieImage, BasicColorUtil.getInstance().ZERO_ARRAY, this.animationBehaviorFactory.getOrCreateInstance());
        Player player = this.soundInterface.getPlayerP();
        if (player == null)
        {
            { JR.Throw(new JException("Sound Was not Initialized")); return default; }
        }
        return new CaptionIndexedAnimation(animationInterface, movieIndexedAnimationInterface, player, this.captionDx, this.captionDy, this.dx, this.dy, this.time, this.animationBehaviorFactory.getOrCreateInstance());
        }
    

        public virtual void setInitialScale(ScaleProperties scaleProperties)
        {
        this.scaleProperties = scaleProperties;
        }
    }
}

