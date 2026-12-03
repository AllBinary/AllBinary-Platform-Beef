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
        public ImageSwtRotationUtil imageSwtRotationUtil;
        public Features features;
        public static ImageRotationUtil instance;

        static this()
        {
            ImageRotationUtil.instance = new ImageRotationUtil();
        }

        public void jfields_ImageRotationUtil()
        {
            this.imageSwtRotationUtil = ImageSwtRotationUtil.getInstance();
            this.features = Features.getInstance();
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
        Image originalImage2 = originalImage;
        if (this.features.isFeature(OpenGLFeatureFactory.getInstance().OPENGL))
        {
            if (image.getType() >= OpenGLESImage.TYPE)
            {
                OpenGLESImage openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(image);
                openGLESImage.openGLESImageProperties.angle = totalAngle;
                return;
            }
            else
            {
                PreLogUtil.put(JR.cat(JR.cat(JR.cat("OpenGL but image is: ", JR.str(image)), " type: "), JR.str(image.getType())), this, "rotateImage");
            }
        }
        Image originalSwtImage = (((Image)(Object)(originalImage2.getImage())));
        GC gc = null;
        Image copySwtImage = null;
        if (image.isMutable())
        {
            SwtMutableImage swtImage = ((SwtMutableImage)(Object)(image));
            copySwtImage = ((Image)(Object)(swtImage.getImage()));
            gc = swtImage.getGc();
            this.imageSwtRotationUtil.rotateImage(originalSwtImage, copySwtImage, gc, totalAngle);
        }
        else
        {
            PreLogUtil.put(JR.cat("No rotation for: ", JR.str(JR.toString(image))), this, "rotateImage");
        }
        }
    

        public virtual Image createRotatedImage(Image originalImage, int32 rotationInDegrees)
        {
        return originalImage;
        }
    }
}

