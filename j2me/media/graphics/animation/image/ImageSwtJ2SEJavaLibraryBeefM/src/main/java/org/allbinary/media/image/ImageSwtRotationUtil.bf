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

    public class ImageSwtRotationUtil
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public ImageUtil imageUtil;
        public GameFeatureFactory gameFeatureFactory;
        public Features features;
        public String NO_COPY;
        public static ImageSwtRotationUtil instance;

        static this()
        {
            ImageSwtRotationUtil.instance = new ImageSwtRotationUtil();
        }

        public void jfields_ImageSwtRotationUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.imageUtil = ImageUtil.getInstance();
            this.gameFeatureFactory = GameFeatureFactory.getInstance();
            this.features = Features.getInstance();
            this.NO_COPY = "SWT should not copy images after initial loading as the alpha is not honored";
        }
    

        public static ImageSwtRotationUtil getInstance()
        {
        return ImageSwtRotationUtil.instance;
        }
    

        public this()
        {
            this.jfields_ImageSwtRotationUtil();
        }
    

        public virtual Image getRotatedImage(Image bufferedImage, int32 totalAngle)
        {
        if (!(this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)))
        {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return bufferedImage;
        }
        return bufferedImage;
        }
    

        public Image getRotatedImage2(Image bufferedImage, Image newBufferedImage, GC gc, float angle)
        {
        if (!(this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)))
        {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return bufferedImage;
        }
        return bufferedImage;
        }
    

        public virtual Image rotateImage(Image originalSwtImage, Image newSwtImage, GC gc, int32 totalAngle)
        {
        return this.getRotatedImage2(originalSwtImage, newSwtImage, gc, totalAngle);
        }
    

        public virtual Image getRotatedImageSWT(Image bufferedImage, Image newSwtImage, GC gc, int32 totalAngle)
        {
        return this.getRotatedImage2(bufferedImage, newSwtImage, gc, totalAngle);
        }
    

        public virtual Image[] getRotatedImages(Image bufferedImage, int32 numberOfFrames, int32 totalAngle)
        {
        Image[] bufferedImageArray = new Image[numberOfFrames];
        int32 angle = 0;
        int32 size = ((int32)bufferedImageArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            angle = (totalAngle / size) * index;
            bufferedImageArray[index] = this.getRotatedImage(bufferedImage, angle);
        }
        return bufferedImageArray;
        }
    

        public virtual Image createSpriteImage(Image[] bufferedImageArray)
        {
        int32 columns = 9;
        int32 rows = 0;
        int32 size = ((int32)bufferedImageArray.Count);
        if (size < columns)
        {
            columns = size;
        }
        rows = (size / columns);
        if ((size % columns) != 0)
        {
            rows++;
        }
        Image firstBufferedImage = bufferedImageArray[0];
        ImageData imageData = firstBufferedImage.getImageData();
        Image bufferedImage = this.imageUtil.create(imageData.width * columns, imageData.height * rows);
        GC gc = new GC(bufferedImage);
        gc.setAntialias(SWT.ON);
        gc.setInterpolation(SWT.HIGH);
        int32 columnIndex = 0;
        int32 rowIndex = 0;
        Image nextBufferedImage = null;
        for (int32 index = 0; index < size; index++)
        {
            if (((index / 9) != 0) && ((index % 9) == 0))
            {
                rowIndex++;
                columnIndex = 0;
            }
            nextBufferedImage = bufferedImageArray[index];
            imageData = nextBufferedImage.getImageData();
            gc.drawImage(bufferedImage, 0, 0, bufferedImage.getBounds().width, bufferedImage.getBounds().height, imageData.width * columnIndex, imageData.height * rowIndex, imageData.width, imageData.height);
            columnIndex++;
        }
        gc.dispose();
        return bufferedImage;
        }
    }
}

