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

    public class ImageCopyUtil
    {
        public LogUtil logUtil;
        public ImageUtil imageUtil;
        public ImageCreationUtil imageCreationUtil;
        public int32 anchor;
        public static ImageCopyUtil instance;

        static this()
        {
            ImageCopyUtil.instance = new ImageCopyUtil();
        }

        public void jfields_ImageCopyUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.imageUtil = ImageUtil.getInstance();
            this.imageCreationUtil = ImageCreationUtil.getInstance();
            this.anchor = Anchor.TOP_LEFT;
        }
    

        public static ImageCopyUtil getInstance()
        {
        return ImageCopyUtil.instance;
        }
    

        public this()
        {
            this.jfields_ImageCopyUtil();
        }
    

        public virtual Image createImageForRotation(Image originalImage)
        {
        return this.createImage(originalImage);
        }
    

        public virtual Image createImage(Image originalImage)
        {
        Image image = this.imageCreationUtil.createImageWH(originalImage.getWidth(), originalImage.getHeight());
        if (image.isMutable())
        {
            image.getGraphics().drawImage(originalImage, 0, 0, this.anchor);
            return image;
        }
        else
        {
            { JR.Throw(new JException("Not Mutable")); return default; }
        }
        }
    

        public virtual Image createImageScale(Image originalImage, float canvasScale, bool resize)
        {
        int32 newWidth = JR.d2i((originalImage.getWidth() * canvasScale));
        int32 newHeight = JR.d2i((originalImage.getHeight() * canvasScale));
        if (resize)
        {
            if (newWidth < newHeight)
            {
                newWidth = newHeight;
            }
            if (newHeight < newWidth)
            {
                newHeight = newWidth;
            }
        }
        BufferedImage originalBufferedImage = this.imageUtil.getBufferedImage(originalImage);
        BufferedImage bufferedImage = this.imageUtil.createBufferedImageWithLargerCanvas(originalBufferedImage, newWidth, newHeight);
        J2SEImmutableImage image = new J2SEImmutableImage(bufferedImage);
        return image;
        }
    }
}

