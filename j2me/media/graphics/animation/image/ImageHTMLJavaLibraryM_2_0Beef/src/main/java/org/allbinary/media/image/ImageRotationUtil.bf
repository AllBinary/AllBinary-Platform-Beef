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

    public class ImageRotationUtil
    {
        public HTMLPlaynUtil playnUtil;
        public static ImageRotationUtil instance;

        static this()
        {
            ImageRotationUtil.instance = new ImageRotationUtil();
        }

        public void jfields_ImageRotationUtil()
        {
            this.playnUtil = HTMLPlaynUtil.getInstance();
        }
    

        public static ImageRotationUtil getInstance()
        {
        return ImageRotationUtil.instance;
        }
    

        public this()
        {
            this.jfields_ImageRotationUtil();
        }
    

        public virtual Image rotateImage(Image originalImage, Image image, int32 totalAngle)
        {
        if (image.isMutable())
        {
            PlaynMutableImage htmlImage = ((PlaynMutableImage)(Object)(image));
            ImageImpl canvasImage = ((ImageImpl)(Object)(htmlImage.getImage()));
            Canvas canvas = this.playnUtil.getCanvas(canvasImage);
            canvas.save();
            canvas.clear();
            canvas.translate(originalImage.getWidth() / 2, originalImage.getHeight() / 2);
            Image image2 = this.rotateImageCanvasSurface(originalImage, image, canvas, totalAngle);
            this.drawImage(originalImage, image, canvas);
            canvas.restore();
            return image2;
        }
        else
        {
            return null;
        }
        }
    

        public virtual Image rotateImageCanvasSurfaceClear(Image originalImage, Image image, Canvas canvasSurface, int32 totalAngle)
        {
        if (image.isMutable())
        {
            canvasSurface.translate((-((originalImage.getWidth()))) / 2, (-((originalImage.getHeight()))) / 2);
            canvasSurface.clear();
            canvasSurface.translate(originalImage.getWidth() / 2, originalImage.getHeight() / 2);
            return this.rotateImageCanvasSurface(originalImage, image, canvasSurface, totalAngle);
        }
        else
        {
            return null;
        }
        }
    

        public virtual Image rotateImageCanvasSurface(Image originalImage, Image image, Canvas canvasSurface, int32 totalAngle)
        {
        if (image.isMutable())
        {
            canvasSurface.rotate(((float)(JMath.toRadians(totalAngle))));
            return image;
        }
        else
        {
            return null;
        }
        }
    

        public virtual void drawImage(Image originalImage, Image image, Canvas canvasSurface)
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
        canvasSurface.draw(originalPlayNImage, (-((originalImage.getWidth()))) / 2, (-((originalImage.getHeight()))) / 2);
        }
    

        public virtual Image createRotatedImage(Image originalImage, int32 rotationInDegrees)
        {
        Image image = ImageCreationUtil.getInstance().createImageWH(originalImage.getWidth(), originalImage.getHeight());
        Image rotatedImage = this.rotateImage(originalImage, image, rotationInDegrees);
        if (rotatedImage == null)
        {
            { JR.Throw(new JException("Not Mutable")); return default; }
        }
        return rotatedImage;
        }
    }
}

