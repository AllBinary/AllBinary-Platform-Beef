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
        public ImageJ2SERotationUtil imageJ2SERotationUtil;
        public static ImageRotationUtil instance;

        static this()
        {
            ImageRotationUtil.instance = new ImageRotationUtil();
        }

        public void jfields_ImageRotationUtil()
        {
            this.imageJ2SERotationUtil = ImageJ2SERotationUtil.getInstance();
        }
    

        public static ImageRotationUtil getInstance()
        {
        return ImageRotationUtil.instance;
        }
    

        public this()
        {
            this.jfields_ImageRotationUtil();
        }
    

        public virtual void rotateImage(Image originalImage, Image image, int32 totalAngle)
        {
        if (image.isMutable())
        {
            J2SEMutableImage j2seImage = ((J2SEMutableImage)(Object)(image));
            BufferedImage newBufferedImage = ((BufferedImage)(Object)(j2seImage.getImage()));
            Image originalAwtImage = null;
            if (originalImage.isMutable())
            {
                J2SEMutableImage originalJ2SEImage = ((J2SEMutableImage)(Object)(originalImage));
                originalAwtImage = ((Image)(Object)(originalJ2SEImage.getImage()));
            }
            else
            {
                J2SEImmutableImage originalJ2SEImage = ((J2SEImmutableImage)(Object)(originalImage));
                originalAwtImage = ((Image)(Object)(originalJ2SEImage.getImage()));
            }
            this.imageJ2SERotationUtil.rotateImage(originalAwtImage, newBufferedImage, totalAngle);
        }
        else
        {
            PreLogUtil.putOE("Not Mutable", this, "getRotatedImage", new JException());
        }
        }
    

        public virtual Image createRotatedImage(Image originalImage, int32 rotationInDegrees)
        {
        Image image = ImageCreationUtil.getInstance().createImageWH(originalImage.getWidth(), originalImage.getHeight());
        if (image.isMutable())
        {
            Image originalAwtImage = null;
            if (originalImage.isMutable())
            {
                J2SEMutableImage originalJ2SEImage = ((J2SEMutableImage)(Object)(originalImage));
                originalAwtImage = ((Image)(Object)(originalJ2SEImage.getImage()));
            }
            else
            {
                J2SEImmutableImage originalJ2SEImage = ((J2SEImmutableImage)(Object)(originalImage));
                originalAwtImage = ((Image)(Object)(originalJ2SEImage.getImage()));
            }
            J2SEMutableImage j2seImage = ((J2SEMutableImage)(Object)(image));
            BufferedImage newBufferedImage = ((BufferedImage)(Object)(j2seImage.getImage()));
            BufferedImage bufferedImage = this.imageJ2SERotationUtil.createRotatedImage(originalAwtImage, newBufferedImage, rotationInDegrees);
            return image;
        }
        else
        {
            { JR.Throw(new JException("Not Mutable")); return default; }
        }
        }
    }
}

