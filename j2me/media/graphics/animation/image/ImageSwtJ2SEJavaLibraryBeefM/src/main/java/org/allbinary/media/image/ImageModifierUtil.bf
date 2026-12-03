// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class ImageModifierUtil
    {
        public LogUtil logUtil;
        public ImageCopyUtil imageCopyUtil;
        public Features features;
        public static ImageModifierUtil instance;

        static this()
        {
            ImageModifierUtil.instance = new ImageModifierUtil();
        }

        public this()
        {
            this.jfields_ImageModifierUtil();
        }

        public void jfields_ImageModifierUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.imageCopyUtil = ImageCopyUtil.getInstance();
            this.features = Features.getInstance();
        }
    

        public static ImageModifierUtil getInstanceOrCreate()
        {
        return ImageModifierUtil.instance;
        }
    

        public virtual void setBasicColorP(BasicColor basicColor)
        {
        }
    

        public virtual void setColor(Image unusedOriginalImage, Image image, int32 imageIndex, BasicColor basicColor)
        {
        Image newBufferedImage = null;
        if (image.isMutable())
        {
            SwtMutableImage swtImage = ((SwtMutableImage)(Object)(image));
            newBufferedImage = ((Image)(Object)(swtImage.getImage()));
        }
        else
        {
            SwtImmutableImage swtImage = ((SwtImmutableImage)(Object)(image));
            newBufferedImage = ((Image)(Object)(swtImage.getImage()));
        }
        int16 r = basicColor.red;
        int16 g = basicColor.green;
        int16 b = basicColor.blue;
        int32 width = image.getWidth();
        int32 height = image.getHeight();
        ImageData imageData = newBufferedImage.getImageData();
        if (imageData.depth == 24)
        {
            int32 rx = 0;
            int32 gx = 0;
            int32 bx = 0;
            int32 index3 = 0;
            for (int32 index = 0; index < width; index++)
            {
                for (int32 index2 = 0; index2 < height; index2++)
                {
                    index3 = (index2 * imageData.bytesPerLine) + (index * 4);
                    rx = (imageData.data[index3] & 0xFF) << 16;
                    gx = (imageData.data[index3 + 1] & 0xFF) << 8;
                    bx = (imageData.data[index3 + 2] & 0xFF);
                    if (((rx != 0) || (gx != 0)) || (bx != 0))
                    {
                        imageData.data[index3] = ((int8)(r));
                        imageData.data[index3 + 1] = ((int8)(g));
                        imageData.data[index3 + 2] = ((int8)(b));
                    }
                }
            }
        }
        }
    

        public virtual void changeColor(Image unusedOriginalImage, Image image, int32 imageIndex, BasicColor basicColor)
        {
        if (this.features.isFeature(OpenGLFeatureFactory.getInstance().OPENGL))
        {
            if (image.getType() >= OpenGLESImage.TYPE)
            {
                OpenGLESImage openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(image);
                openGLESImage.imageProcessor = ModifierOpenGLESImageProcessor.getInstance();
                openGLESImage.openGLESImageProperties.redf = basicColor.getRedComponent();
                openGLESImage.openGLESImageProperties.greenf = basicColor.getGreenComponent();
                openGLESImage.openGLESImageProperties.bluef = basicColor.getBlueComponent();
                return;
            }
        }
        Image newBufferedImage = null;
        if (image.isMutable())
        {
            SwtMutableImage swtImage = ((SwtMutableImage)(Object)(image));
            newBufferedImage = ((Image)(Object)(swtImage.getImage()));
        }
        else
        {
            SwtImmutableImage swtImage = ((SwtImmutableImage)(Object)(image));
            newBufferedImage = ((Image)(Object)(swtImage.getImage()));
        }
        float MAX = 255;
        float r = (((float)(basicColor.red))) / MAX;
        float g = (((float)(basicColor.green))) / MAX;
        float b = (((float)(basicColor.blue))) / MAX;
        int32 rx = 0;
        int32 gx = 0;
        int32 bx = 0;
        ImageData imageData = newBufferedImage.getImageData();
        if (imageData.depth == 24)
        {
            int32 size = ((int32)imageData.data.Count);
            for (int32 index = 0; index < size; index += 4)
            {
                rx = (imageData.data[index] & 0xFF) << 16;
                gx = (imageData.data[index + 1] & 0xFF) << 8;
                bx = (imageData.data[index + 2] & 0xFF);
                rx = JR.d2i(rx * r);
                gx = JR.d2i(gx * g);
                bx = JR.d2i(bx * b);
                imageData.data[index] = ((int8)(rx));
                imageData.data[index + 1] = ((int8)(gx));
                imageData.data[index + 2] = ((int8)(bx));
            }
        }
        }
    

        public virtual void setAlpha(Image unusedOriginalImage, Image image, int32 imageIndex, int32 alphaInt)
        {
        if (this.features.isFeature(OpenGLFeatureFactory.getInstance().OPENGL))
        {
            if (image.getType() >= OpenGLESImage.TYPE)
            {
                OpenGLESImage openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(image);
                openGLESImage.imageProcessor = ModifierOpenGLESImageProcessor.getInstance();
                openGLESImage.openGLESImageProperties.alphaf = (((float)(alphaInt))) / 255.0f;
                return;
            }
        }
        this.setAlphaSWT(image, alphaInt);
        }
    

        public virtual void setAlphaSWT(Image image, int32 alphaInt)
        {
        int8 alpha = ((int8)(alphaInt));
        Image newBufferedImage = null;
        if (image.isMutable())
        {
            SwtMutableImage swtImage = ((SwtMutableImage)(Object)(image));
            newBufferedImage = ((Image)(Object)(swtImage.getImage()));
        }
        else
        {
            SwtImmutableImage swtImage = ((SwtImmutableImage)(Object)(image));
            newBufferedImage = ((Image)(Object)(swtImage.getImage()));
        }
        newBufferedImage.getImageData().alpha = alpha;
        }
    

        public virtual Image[] getImageArray(Image[] originalImageArray)
        {
        {
            Image[] newImageArray = new Image[((int32)originalImageArray.Count)];
            int32 size = ((int32)newImageArray.Count);
            Image originalImage = null;
            for (int32 index = 0; index < size; index++)
            {
                originalImage = originalImageArray[index];
                Image image = this.imageCopyUtil.createImage(originalImage);
                newImageArray[index] = image;
            }
            return newImageArray;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.putOE(commonStrings.EXCEPTION, this, "getImageArray", e);
            return originalImageArray;
        }
        }
    

        public virtual void handleImage(Image[] imageArray, int32 index, Image image)
        {
        }
    

        public virtual void reset()
        {
        }
    }
}

