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
        public ImageUtil imageUtil;
        public int32[] colorArray;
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
            this.imageUtil = ImageUtil.getInstance();
            this.colorArray = new int32[1];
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
        BufferedImage newBufferedImage = this.imageUtil.getBufferedImage(image);
        int16 r = basicColor.red;
        int16 g = basicColor.green;
        int16 b = basicColor.blue;
        int32 width = image.getWidth();
        int32 height = image.getHeight();
        ColorModel colorModel = null;
        Object dataElements = null;
        int32 ax = 0;
        int32 rx = 0;
        int32 gx = 0;
        int32 bx = 0;
        for (int32 index = 0; index < width; index++)
        {
            for (int32 index2 = 0; index2 < height; index2++)
            {
                colorModel = newBufferedImage.getColorModel();
                dataElements = newBufferedImage.getRaster().getDataElements(index, index2, null);
                ax = colorModel.getAlpha(dataElements);
                rx = colorModel.getRed(dataElements);
                gx = colorModel.getGreen(dataElements);
                bx = colorModel.getBlue(dataElements);
                if (((rx != 0) || (gx != 0)) || (bx != 0))
                {
                    newBufferedImage.setRGB(index, index2, (((ax << 24) | (r << 16)) | (g << 8)) | (b));
                }
            }
        }
        }
    

        public virtual void changeColor(Image unusedOriginalImage, Image image, int32 imageIndex, BasicColor basicColor)
        {
        BufferedImage newBufferedImage = this.imageUtil.getBufferedImage(image);
        float MAX = 255;
        float r = (((float)(basicColor.red))) / MAX;
        float g = (((float)(basicColor.green))) / MAX;
        float b = (((float)(basicColor.blue))) / MAX;
        int32 width = image.getWidth();
        int32 height = image.getHeight();
        ColorModel colorModel = null;
        Object dataElements = null;
        int32 ax = 0;
        int32 rx = 0;
        int32 gx = 0;
        int32 bx = 0;
        for (int32 index = 0; index < width; index++)
        {
            for (int32 index2 = 0; index2 < height; index2++)
            {
                colorModel = newBufferedImage.getColorModel();
                dataElements = newBufferedImage.getRaster().getDataElements(index, index2, null);
                ax = colorModel.getAlpha(dataElements);
                rx = colorModel.getRed(dataElements);
                gx = colorModel.getGreen(dataElements);
                bx = colorModel.getBlue(dataElements);
                rx = JR.d2i(rx * r);
                gx = JR.d2i(gx * g);
                bx = JR.d2i(bx * b);
                newBufferedImage.setRGB(index, index2, (((ax << 24) | (rx << 16)) | (gx << 8)) | (bx));
            }
        }
        }
    

        public virtual void setAlpha(Image unusedOriginalImage, Image image, int32 imageIndex, int32 alphaInt)
        {
        int8 alpha = ((int8)(alphaInt));
        BufferedImage newBufferedImage = this.imageUtil.getBufferedImage(image);
        int32 width = image.getWidth();
        int32 height = image.getHeight();
        WritableRaster raster = newBufferedImage.getAlphaRaster();
        for (int32 index = 0; index < width; index++)
        {
            for (int32 index2 = 0; index2 < height; index2++)
            {
                raster.getPixel(index, index2, this.colorArray);
                this.colorArray[0] = alpha & this.colorArray[0];
                raster.setPixel(index, index2, this.colorArray);
            }
        }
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
                Image image = ImageCreationUtil.getInstance().createImageWH(originalImage.getWidth(), originalImage.getHeight());
                image.getGraphics().drawImage(originalImage, 0, 0, Anchor.TOP_LEFT);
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

