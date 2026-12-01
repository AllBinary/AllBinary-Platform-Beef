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

    public class ImageScaleUtil
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public ImageCopyUtil imageCopyUtil;
        public GameFeatureFactory gameFeatureFactory;
        public Features features;
        public String NO_COPY;
        public static ImageScaleUtil instance;

        static this()
        {
            ImageScaleUtil.instance = new ImageScaleUtil();
        }

        public void jfields_ImageScaleUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.imageCopyUtil = ImageCopyUtil.getInstance();
            this.gameFeatureFactory = GameFeatureFactory.getInstance();
            this.features = Features.getInstance();
            this.NO_COPY = "SWT should not copy images after initial loading as the alpha is not honored";
        }
    

        public static ImageScaleUtil getInstance()
        {
        return ImageScaleUtil.instance;
        }
    

        public this()
        {
            this.jfields_ImageScaleUtil();
        }
    

        public virtual Image createImage2(ImageCache imageCache, Image originalImage, float scaleNominatorX, float scaleDenominatorX, float scaleNominatorY, float scaleDenominatorY, bool cached)
        {
        return this.createImage3(imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, true);
        }
    

        public virtual Image createImage3(ImageCache imageCache, Image originalImage, float scaleNominatorX, float scaleDenominatorX, float scaleNominatorY, float scaleDenominatorY, bool cached, bool mutable)
        {
        if (!(this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)))
        {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return originalImage;
        }
        int32 width = originalImage.getWidth();
        int32 height = originalImage.getHeight();
        float scaleX = scaleNominatorX / scaleDenominatorX;
        float scaleY = scaleNominatorY / scaleDenominatorY;
        Image scaledImage = this.imageCopyUtil.createImageWH(originalImage, JR.d2i((scaleX * width)), JR.d2i((scaleY * height)), mutable);
        return scaledImage;
        }
    

        public virtual void scale2(Image originalImage, Image[] originalImageArray, Image[] ximageToShowArray, int32 unused, float scaleX, float scaleY, float maxScaleX, float maxScaleY)
        {
        this.scale(originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY, true);
        }
    

        public virtual void scale(Image originalImage, Image[] originalImageArray, Image[] ximageToShowArray, int32 unused, float scaleX, float scaleY, float maxScaleX, float maxScaleY, bool mutable)
        {
        int32 width = originalImage.getWidth();
        int32 height = originalImage.getHeight();
        Image scaledImage = this.imageCopyUtil.createImageWH(originalImage, JR.d2i((scaleX * width)), JR.d2i((scaleY * height)), mutable);
        originalImageArray[0] = scaledImage;
        }
    }
}

