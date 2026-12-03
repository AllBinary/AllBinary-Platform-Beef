// Generated Code Do Not Modify
//
// AllBinary Open License Version 1
// Copyright (c) 2023 AllBinary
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

    public class ImageJ2MEScaleUtil
    {
        public LogUtil logUtil;
        public static ImageJ2MEScaleUtil instance;

        static this()
        {
            ImageJ2MEScaleUtil.instance = new ImageJ2MEScaleUtil();
        }

        public void jfields_ImageJ2MEScaleUtil()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static ImageJ2MEScaleUtil getInstance()
        {
        return ImageJ2MEScaleUtil.instance;
        }
    

        public this()
        {
            this.jfields_ImageJ2MEScaleUtil();
        }
    

        public virtual Image[] scaleArray(Image[] images, int32 width, int32 height)
        {
        Image[] scaledImages = new Image[((int32)images.Count)];
        for (int32 index = ((int32)images.Count); (--index) >= 0; )
        {
            scaledImages[index] = this.scale(images[index], width, height);
        }
        return scaledImages;
        }
    

        public virtual Image scale(Image image, int32 width, int32 height)
        {
        CoreImage originalPlayNImage = null;
        if (image.isMutable())
        {
            PlaynMutableImage originalHTMLImage = ((PlaynMutableImage)(Object)(image));
            originalPlayNImage = ((CoreImage)(Object)(originalHTMLImage.getImage()));
        }
        else
        {
            PlaynImmutableImage originalHTMLImage = ((PlaynImmutableImage)(Object)(image));
            originalPlayNImage = ((CoreImage)(Object)(originalHTMLImage.getImage()));
        }
        Image scaledImage = Image.createImageWH(width, height);
        PlaynMutableImage htmlImage = ((PlaynMutableImage)(Object)(scaledImage));
        ImageImpl scaledPlayNImage = ((ImageImpl)(Object)(htmlImage.getImage()));
        Canvas canvas = (((HtmlGraphics)(Object)(PlayN.getInstance().graphics()))).get(((HtmlImage)(Object)(scaledPlayNImage)));
        canvas.drawScale(originalPlayNImage, 0, 0, scaledImage.getWidth(), scaledImage.getHeight(), 0, 0, image.getWidth(), image.getHeight());
        return scaledImage;
        }
    }
}

