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
        public int32 anchor;
        public BasicArrayList imageBasicArrayList;
        public BasicArrayList scaledImageBasicArrayList;
        public BasicArrayList scaleXBasicArrayList;
        public BasicArrayList scaleYBasicArrayList;
        public static ImageScaleUtil instance;

        static this()
        {
            ImageScaleUtil.instance = new ImageScaleUtil();
        }

        public void jfields_ImageScaleUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.anchor = Anchor.TOP_LEFT;
            this.imageBasicArrayList = new BasicArrayListD();
            this.scaledImageBasicArrayList = new BasicArrayListD();
            this.scaleXBasicArrayList = new BasicArrayListD();
            this.scaleYBasicArrayList = new BasicArrayListD();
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
        AndroidImageInterface originalAndroidImage = ((AndroidImageInterface)(Object)(originalImage));
        Bitmap originalBitmap = originalAndroidImage.getBitmap();
        int32 width = JR.d2i((originalBitmap.getWidth() * scaleX));
        int32 height = JR.d2i((originalBitmap.getHeight() * scaleY));
        int32 index = this.imageBasicArrayList.indexOf(originalImage);
        bool alreadyAvailable = false;
        if (index >= 0)
        {
            Object scaleX2Float = ((Object)(this.scaleXBasicArrayList.get(index)));
            float scaleX2 = JR.floatValue(scaleX2Float);
            Object scaleY2Float = ((Object)(this.scaleYBasicArrayList.get(index)));
            float scaleY2 = JR.floatValue(scaleY2Float);
            if ((scaleX2 == scaleX) && (scaleY2 == scaleY))
            {
                alreadyAvailable = true;
            }
        }
        if (alreadyAvailable)
        {
            return ((Image)(Object)(this.scaledImageBasicArrayList.get(index)));
        }
        else
        {
            Image scaledImage = this.getScaledImage(imageCache, originalImage, scaleX, scaleY, width, height, cached);
            this.imageBasicArrayList.add(originalImage);
            this.scaledImageBasicArrayList.add(scaledImage);
            this.scaleXBasicArrayList.add(scaleX);
            this.scaleYBasicArrayList.add(scaleY);
            return scaledImage;
        }
        }
    

        public Image getScaledImage(ImageCache imageCache, Image originalImage, float scaleX, float scaleY, int32 width, int32 height, bool cached)
        {
        Image image = NullImage.NULL_IMAGE;
        if (cached)
        {
            image = imageCache.get(JR.getClass(this), width, height);
        }
        else
        {
            image = imageCache.get(this.commonStrings.CREATE_IMAGE, width, height);
        }
        if (image.isMutable())
        {
            Matrix matrix = new Matrix();
            this.scale(image, matrix, scaleX, scaleY);
            image.getGraphics().drawImage(originalImage, 0, 0, this.anchor);
            return image;
        }
        else
        {
            { JR.Throw(new JException("Not Mutable")); return default; }
        }
        }
    

        public void scale(Image image, Matrix matrix, float scaleX, float scaleY)
        {
        matrix.setScale(scaleX, scaleY);
        Canvas canvas = (((AndroidImageInterface)(Object)(image))).getCanvas();
        canvas.concat(matrix);
        }
    }
}

