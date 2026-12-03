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
        public CommonStrings commonStrings;
        public GameFeatureFactory gameFeatureFactory;
        public Features features;
        public OpenGLFeatureFactory openGLFeatureFactory;
        public OpenGLUtil openGLUtil;
        public OpenGLESImageExclusionUtil openGLESImageExclusionUtil;
        public String NO_COPY;
        public String UNABLE;
        public String INFORMATION;
        public String LEADERBOARD;
        public static ImageCopyUtil instance;

        static this()
        {
            ImageCopyUtil.instance = new ImageCopyUtil();
        }

        public void jfields_ImageCopyUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.gameFeatureFactory = GameFeatureFactory.getInstance();
            this.features = Features.getInstance();
            this.openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
            this.openGLUtil = OpenGLUtil.getInstance();
            this.openGLESImageExclusionUtil = OpenGLESImageExclusionUtil.getInstance();
            this.NO_COPY = "SWT should not copy images after initial loading as the alpha is not honored";
            this.UNABLE = "Unable to scale image without dimensions";
            this.INFORMATION = "about_";
            this.LEADERBOARD = "leaderboard";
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
        if (this.features.isFeature(this.openGLFeatureFactory.OPENGL))
        {
            Image image = originalImage;
            image = SwtOpenGLESImageBridge.addImage(this.openGLUtil, image);
            return image;
        }
        else
        {
            return this.createImage(originalImage);
        }
        }
    

        public virtual Image createImage(Image originalImage)
        {
        if (!(this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)))
        {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return originalImage;
        }
        Image originalImage2 = originalImage;
        if (this.features.isFeature(this.openGLFeatureFactory.OPENGL))
        {
            if (originalImage.getType() >= OpenGLESImage.TYPE)
            {
                OpenGLESImage openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(originalImage);
                originalImage2 = SwtOpenGLESImageBridge.getBitmapImage(openGLESImage);
            }
        }
        Image image = null;
        if (originalImage2.isMutable())
        {
            SwtMutableImage originalMutableImage = ((SwtMutableImage)(Object)(originalImage2));
            image = new SwtMutableImage(SwtDeviceComponent.createImage(originalMutableImage.image.getImageData()));
        }
        else
        {
            SwtImmutableImage originalImmutableImage = ((SwtImmutableImage)(Object)(originalImage2));
            image = new SwtMutableImage(SwtDeviceComponent.createImage(originalImmutableImage.image.getImageData()));
        }
        image = SwtOpenGLESImageBridge.addImage(this.openGLUtil, image);
        return image;
        }
    

        public virtual Image createImageWH(Image originalImage, int32 width, int32 height, bool mutable)
        {
        Image originalImage2 = originalImage;
        if (!(this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)))
        {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return originalImage;
        }
        if (this.features.isFeature(this.openGLFeatureFactory.OPENGL))
        {
            if (SwtOpenGLESImageBridge.isCustomScaling(this.openGLESImageExclusionUtil, originalImage))
            {
                return this.createImage2(originalImage, width, height, mutable);
            }
            if (originalImage.getType() >= OpenGLESImage.TYPE)
            {
                OpenGLESImage openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(originalImage);
                originalImage2 = SwtOpenGLESImageBridge.getBitmapImage(openGLESImage);
            }
        }
        Image image = null;
        if (originalImage2.isMutable() && mutable)
        {
            SwtMutableImage originalMutableImage = ((SwtMutableImage)(Object)(originalImage2));
            if (originalMutableImage.getImage() != null)
            {
                ImageData imageData2 = originalMutableImage.image.getImageData();
                ImageData imageData = imageData2.scaledTo(width, height);
                image = new SwtMutableImage(SwtDeviceComponent.createImage(imageData));
            }
            else
            {
                image = new SwtMutableImage(originalMutableImage.getName(), new PostLoadSwtMutableImageProcessor(originalMutableImage));
            }
        }
        else
        {
            SwtImmutableImage originalImmutableImage = ((SwtImmutableImage)(Object)(originalImage2));
            if (originalImmutableImage.getImage() != null)
            {
                ImageData imageData2 = originalImmutableImage.image.getImageData();
                if ((width > 0) && (height > 0))
                {
                    ImageData imageData = imageData2.scaledTo(width, height);
                    image = new SwtImmutableImage(originalImage.getName(), SwtDeviceComponent.createImage(imageData));
                }
                else
                {
                    this.logUtil.putF(this.UNABLE, this, this.commonStrings.CONSTRUCTOR);
                    image = new SwtImmutableImage(originalImmutableImage.getName(), new PostLoadSwtImmutableImageProcessor(originalImmutableImage));
                }
            }
            else
            {
                image = new SwtImmutableImage(originalImmutableImage.getName(), new PostLoadSwtImmutableImageProcessor(originalImmutableImage));
            }
        }
        image = SwtOpenGLESImageBridge.addImage(this.openGLUtil, image);
        return image;
        }
    

        public virtual Image createImage2(Image originalImage, int32 width, int32 height, bool mutable)
        {
        Image originalImage2 = originalImage;
        if (!(this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)))
        {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return originalImage;
        }
        Image image = null;
        if (this.features.isFeature(this.openGLFeatureFactory.OPENGL))
        {
            DisplayInfoSingleton displayInfoSingleton = DisplayInfoSingleton.getInstance();
            if (originalImage.getType() >= OpenGLESImage.TYPE)
            {
                OpenGLESImage openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(originalImage);
                OpenGLESImageProperties openGLESImageProperties = openGLESImage.openGLESImageProperties;
                int32 openGLWidth = openGLESImage.openGLBitmap.getWidth();
                int32 openGLHeight = openGLESImage.openGLBitmap.getHeight();
                openGLESImageProperties.scaleX2 = ((((float)(width))) / openGLWidth);
                openGLESImageProperties.scaleX = openGLESImageProperties.scaleX2;
                openGLESImageProperties.scaleY2 = ((((float)(height))) / openGLHeight);
                openGLESImageProperties.scaleY = openGLESImageProperties.scaleY2;
                openGLESImageProperties.scaleX = openGLESImageProperties.scaleX * 0.75f;
                openGLESImageProperties.scaleY = openGLESImageProperties.scaleY * 0.75f;
                if ((originalImage.getHeight() % 2) != 0)
                {
                    openGLESImageProperties.scaleX2 += (1.0f / openGLWidth);
                    openGLESImageProperties.scaleY2 += (1.0f / openGLHeight);
                }
                image = SwtOpenGLESImageBridge.asImage(openGLESImage);
            }
            else
            {
                image = originalImage;
                OpenGLESImage openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(SwtOpenGLESImageBridge.addImage(this.openGLUtil, image));
                OpenGLESImageProperties openGLESImageProperties = openGLESImage.openGLESImageProperties;
                openGLESImageProperties.scaleX2 = ((((float)(width))) / openGLESImage.getWidth());
                openGLESImageProperties.scaleX = openGLESImageProperties.scaleX2;
                openGLESImageProperties.scaleY2 = ((((float)(height))) / openGLESImage.getHeight());
                openGLESImageProperties.scaleY = openGLESImageProperties.scaleY2;
                if (JString.startsWith(image.getName(), this.INFORMATION))
                {
                    openGLESImage.openGLESImageTranslate = new OpenGLESDeviceImageTranslate();
                    OpenGLESDeviceImageTranslate openGLESDeviceImageTranslate = ((OpenGLESDeviceImageTranslate)(Object)(openGLESImage.openGLESImageTranslate));
                    openGLESDeviceImageTranslate.translateX = (displayInfoSingleton.getLastWidth() / 1.4f) / openGLESImageProperties.scaleX;
                    openGLESDeviceImageTranslate.translateY = (displayInfoSingleton.getLastHeight() / 4) / openGLESImageProperties.scaleY;
                    openGLESImageProperties.scaleX = openGLESImageProperties.scaleX * 0.25f;
                    openGLESImageProperties.scaleY = openGLESImageProperties.scaleY * 0.25f;
                }
                else
                {
                    openGLESImageProperties.scaleX = openGLESImageProperties.scaleX * 0.75f;
                    openGLESImageProperties.scaleY = openGLESImageProperties.scaleY * 0.75f;
                    if (JString.startsWith(image.getName(), this.LEADERBOARD))
                    {
                        openGLESImage.openGLESImageTranslate = new OpenGLESDeviceImageTranslate();
                        OpenGLESDeviceImageTranslate openGLESDeviceImageTranslate = ((OpenGLESDeviceImageTranslate)(Object)(openGLESImage.openGLESImageTranslate));
                        openGLESDeviceImageTranslate.translateX = ((-((displayInfoSingleton.getLastWidth()))) / 40) / openGLESImageProperties.scaleX;
                    }
                    if (JString.startsWith(image.getName(), this.LEADERBOARD))
                    {
                    }
                    else
                    {
                        openGLESImageProperties.scaleX = 1.0f;
                        openGLESImageProperties.scaleY = 1.0f;
                    }
                }
                image = SwtOpenGLESImageBridge.asImage(openGLESImage);
            }
        }
        else
        {
            if (originalImage2.isMutable() && mutable)
            {
                SwtMutableImage originalMutableImage = ((SwtMutableImage)(Object)(originalImage2));
                if (originalMutableImage.getImage() != null)
                {
                    ImageData imageData2 = originalMutableImage.image.getImageData();
                    ImageData imageData = imageData2.scaledTo(width, height);
                    image = new SwtMutableImage(SwtDeviceComponent.createImage(imageData));
                }
                else
                {
                    image = new SwtMutableImage(originalMutableImage.getName(), new PostLoadSwtMutableImageProcessor(originalMutableImage));
                }
            }
            else
            {
                SwtImmutableImage originalImmutableImage = ((SwtImmutableImage)(Object)(originalImage2));
                if (originalImmutableImage.getImage() != null)
                {
                    ImageData imageData2 = originalImmutableImage.image.getImageData();
                    ImageData imageData = imageData2.scaledTo(width, height);
                    image = new SwtImmutableImage(originalImage.getName(), SwtDeviceComponent.createImage(imageData));
                }
                else
                {
                    image = new SwtImmutableImage(originalImmutableImage.getName(), new PostLoadSwtImmutableImageProcessor(originalImmutableImage));
                }
            }
            image = SwtOpenGLESImageBridge.addImage(this.openGLUtil, image);
        }
        return image;
        }
    

        public virtual Image createImageScale(Image originalImage, float canvasScale, bool resize)
        {
        if (!(this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)))
        {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return originalImage;
        }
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
        Image image = this.createImageWH(originalImage, newWidth, newHeight, true);
        if (image.isMutable())
        {
            ImageData originalImageData = (((Image)(Object)(originalImage.getImage()))).getImageData();
            SwtMutableImage mutableImage2 = ((SwtMutableImage)(Object)(image));
            int32 halfWidthDelta = (newWidth - originalImage.getWidth()) / 2;
            int32 halfHeightDelta = (newHeight - originalImage.getHeight()) / 2;
            int32[] originalPixelArray = new int32[originalImage.getWidth() * originalImage.getHeight()];
            int32[] newPixelArray = new int32[image.getWidth() * image.getHeight()];
            int32 width = originalImage.getWidth();
            int32 height = originalImage.getHeight();
            for (int32 i = 0; i < height; i++)
            {
                originalImageData.getPixels(0, i, width, originalPixelArray, (i * width));
            }
            for (int32 index = halfWidthDelta; index < width; index++)
            {
                for (int32 index2 = halfHeightDelta; index2 < height; index2++)
                {
                    newPixelArray[index + (index2 * width)] = originalPixelArray[(index - halfWidthDelta) + ((index2 - halfHeightDelta) * width)];
                }
            }
            (((Image)(Object)(mutableImage2.getImage()))).getImageData().setPixels(0, 0, image.getWidth(), newPixelArray, 0);
            return image;
        }
        else
        {
            SwtImmutableImage originalImmutableImage = ((SwtImmutableImage)(Object)(image));
            ImageData originalImageData = (((Image)(Object)(originalImage.getImage()))).getImageData();
            int32 halfWidthDelta = (newWidth - originalImage.getWidth()) / 2;
            int32 halfHeightDelta = (newHeight - originalImage.getHeight()) / 2;
            int32[] originalPixelArray = new int32[originalImage.getWidth() * originalImage.getHeight()];
            int32[] newPixelArray = new int32[image.getWidth() * image.getHeight()];
            int32 width = originalImage.getWidth();
            int32 height = originalImage.getHeight();
            for (int32 i = 0; i < height; i++)
            {
                originalImageData.getPixels(0, i, width, originalPixelArray, (i * width));
            }
            for (int32 index = halfWidthDelta; index < width; index++)
            {
                for (int32 index2 = halfHeightDelta; index2 < height; index2++)
                {
                    newPixelArray[index + (index2 * width)] = originalPixelArray[(index - halfWidthDelta) + ((index2 - halfHeightDelta) * width)];
                }
            }
            (((Image)(Object)(originalImmutableImage.getImage()))).getImageData().setPixels(0, 0, image.getWidth(), newPixelArray, 0);
            return image;
        }
        }
    }
}

