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
        public HTMLPlaynUtil playnUtil;
        public static ImageScaleUtil instance;

        static this()
        {
            ImageScaleUtil.instance = new ImageScaleUtil();
        }

        public void jfields_ImageScaleUtil()
        {
            this.playnUtil = HTMLPlaynUtil.getInstance();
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
        float scaleX = scaleNominatorX / scaleDenominatorX;
        float scaleY = scaleNominatorY / scaleDenominatorY;
        return this.createImage(imageCache, originalImage, scaleX, scaleY, cached);
        }
    

        public virtual Image createImage(ImageCache imageCache, Image originalImage, float scaleX, float scaleY, bool cached)
        {
        return this.createImageInternal(originalImage, scaleX, scaleY);
        }
    

        public virtual Image createImageInternal(Image originalImage, float scaleX, float scaleY)
        {
        Image image = ImageCreationUtil.getInstance().createImageWH(JR.d2i((originalImage.getWidth() * scaleX)), JR.d2i((originalImage.getHeight() * scaleY)));
        if (image.isMutable())
        {
            CoreImage originalPlayNImage = null;
            if (originalImage.isMutable())
            {
                PlaynMutableImage originalHTMLImage = ((PlaynMutableImage)(Object)(originalImage));
                originalPlayNImage = ((CoreImage)(Object)(originalHTMLImage.getImage()));
            }
            else
            {
                PlaynImmutableImage originalHTMLImage = ((PlaynImmutableImage)(Object)(originalImage));
                originalPlayNImage = ((CoreImage)(Object)(originalHTMLImage.getImage()));
            }
            PlaynMutableImage htmlImage = ((PlaynMutableImage)(Object)(image));
            ImageImpl canvasImage = ((ImageImpl)(Object)(htmlImage.getImage()));
            Canvas canvas = this.playnUtil.getCanvas(canvasImage);
            canvas.drawScale(originalPlayNImage, 0, 0, image.getWidth(), image.getHeight(), 0, 0, originalImage.getWidth(), originalImage.getHeight());
            return image;
        }
        else
        {
            { JR.Throw(new JException("Not Mutable")); return default; }
        }
        }
    }
}

