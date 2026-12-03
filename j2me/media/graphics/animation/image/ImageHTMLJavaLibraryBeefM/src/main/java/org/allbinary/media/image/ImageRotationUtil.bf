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
        public static ImageRotationUtil instance;

        static this()
        {
            ImageRotationUtil.instance = new ImageRotationUtil();
        }
    

        public static ImageRotationUtil getInstance()
        {
        return ImageRotationUtil.instance;
        }
    

        public this()
        {
        }
    

        public virtual Image createRotatedImage(Image originalImage, int32 rotationInDegrees)
        {
        Image image = ImageCreationUtil.getInstance().getInstance(originalImage.getWidth(), originalImage.getHeight());
        if (image.isMutable())
        {
            Image originalPlayNImage = null;
            if (originalImage.isMutable())
            {
                PlaynMutableImage originalHTMLImage = ((PlaynMutableImage)(Object)(originalImage));
                originalPlayNImage = ((Image)(Object)(originalHTMLImage.getImage()));
            }
            else
            {
                PlaynImmutableImage originalHTMLImage = ((PlaynImmutableImage)(Object)(originalImage));
                originalPlayNImage = ((Image)(Object)(originalHTMLImage.getImage()));
            }
            PlaynMutableImage htmlImage = ((PlaynMutableImage)(Object)(image));
            CanvasImage canvasImage = ((CanvasImage)(Object)(htmlImage.getImage()));
            CanvasSurface canvasSurface = htmlImage.getCanvasSurface(canvasImage);
            canvasSurface.translate(originalPlayNImage.width() / 2, originalPlayNImage.height() / 2);
            canvasSurface.rotate(((float)(JMath.toRadians(rotationInDegrees))));
            canvasSurface.drawImage(originalPlayNImage, (-((originalPlayNImage.width()))) / 2, (-((originalPlayNImage.height()))) / 2);
            return image;
        }
        else
        {
            { JR.Throw(new JException("Not Mutable")); return default; }
        }
        }
    }
}

