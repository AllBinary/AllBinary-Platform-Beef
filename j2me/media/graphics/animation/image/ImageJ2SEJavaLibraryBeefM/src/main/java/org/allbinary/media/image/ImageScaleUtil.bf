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
        public ImageUtil imageUtil;
        public ImageJ2SEUtil imageJ2SEUtil;
        public ImageCreationUtil imageCreationUtil;
        public static ImageScaleUtil instance;

        static this()
        {
            ImageScaleUtil.instance = new ImageScaleUtil();
        }

        public void jfields_ImageScaleUtil()
        {
            this.imageUtil = ImageUtil.getInstance();
            this.imageJ2SEUtil = ImageJ2SEUtil.getInstance();
            this.imageCreationUtil = ImageCreationUtil.getInstance();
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
        int32 width = originalImage.getWidth();
        int32 height = originalImage.getHeight();
        float scaleX = scaleNominatorX / scaleDenominatorX;
        float scaleY = scaleNominatorY / scaleDenominatorY;
        Image image = null;
        if (cached)
        {
            image = imageCache.get(JR.getClass(this), JR.d2i((width * scaleX)), JR.d2i((height * scaleY)));
        }
        else
        {
            image = imageCache.get("createImage", JR.d2i((width * scaleX)), JR.d2i((height * scaleY)));
        }
        this.scale(originalImage, image, scaleX, scaleY, true);
        return image;
        }
    

        public virtual void scale2(Image originalImage, Image[] originalImageArray, Image[] ximageToShowArray, int32 unused, float scaleX, float scaleY, float maxScaleX, float maxScaleY)
        {
        if (((maxScaleX * originalImage.getWidth()) > originalImageArray[0].getWidth()) || ((maxScaleY * originalImage.getHeight()) > originalImageArray[0].getHeight()))
        {
            originalImageArray[0] = this.imageCreationUtil.createImage(originalImage.getWidth(), originalImage.getHeight(), maxScaleX, maxScaleY);
        }
        this.scale(originalImage, originalImageArray[0], scaleX, scaleY, false);
        }
    

        public virtual void scale(Image originalImage, Image newMaxSizeImage, float scaleX, float scaleY, bool clear)
        {
        BufferedImage bufferedImage = this.imageUtil.getBufferedImage(originalImage);
        BufferedImage newBufferedImage = this.imageUtil.getBufferedImage(newMaxSizeImage);
        AffineTransform at = AffineTransform.getScaleInstance(scaleX, scaleY);
        Graphics2D g = newBufferedImage.createGraphics();
        if (clear)
        {
            g.setBackground(this.imageJ2SEUtil.TRANSPARENT_COLOR);
            g.clearRect(0, 0, newBufferedImage.getWidth(), newBufferedImage.getHeight());
        }
        g.drawRenderedImage(bufferedImage, at);
        g.dispose();
        }
    }
}

