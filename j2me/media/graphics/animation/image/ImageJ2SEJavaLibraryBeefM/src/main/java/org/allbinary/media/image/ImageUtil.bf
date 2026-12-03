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

    public class ImageUtil
    {
        public CommonStrings commonStrings;
        public CommonSeps commonSeps;
        public String IIOIMAGE_POOL_NAME;
        public String CREATE_BUFFERED_IMAGE;
        public static ImageUtil instance;

        static this()
        {
            ImageUtil.instance = new ImageUtil();
        }

        public void jfields_ImageUtil()
        {
            this.commonStrings = CommonStrings.getInstance();
            this.commonSeps = CommonSeps.getInstance();
            this.IIOIMAGE_POOL_NAME = "IIOIMAGE_POOL_NAME";
            this.CREATE_BUFFERED_IMAGE = "createBufferedImage";
        }
    

        public static ImageUtil getInstance()
        {
        return ImageUtil.instance;
        }
    

        public this()
        {
            this.jfields_ImageUtil();
        }
    

        public GraphicsConfiguration getDefaultConfiguration()
        {
        GraphicsEnvironment ge = GraphicsEnvironment.getLocalGraphicsEnvironment();
        GraphicsDevice gd = ge.getDefaultScreenDevice();
        return gd.getDefaultConfiguration();
        }
    

        public virtual BufferedImage create(int32 width, int32 height)
        {
        GraphicsConfiguration graphicsConfiguration = this.getDefaultConfiguration();
        return graphicsConfiguration.createCompatibleImage(width, height, Transparency.TRANSLUCENT);
        }
    

        public virtual BufferedImage[] createBufferedImageForResize(BufferedImage[] bufferedImageArray, int32 percent, bool scale)
        {
        int32 size = ((int32)bufferedImageArray.Count);
        BufferedImage[] scaledBufferedImageArray = new BufferedImage[size];
        BufferedImage bufferedImage = null;
        for (int32 index = 0; index < size; index++)
        {
            bufferedImage = bufferedImageArray[index];
            int32 newWidth = ((bufferedImage.getWidth() * percent) / 100);
            int32 newHeight = ((bufferedImage.getHeight() * percent) / 100);
            scaledBufferedImageArray[index] = this.createBufferedImage(bufferedImage, newWidth, newHeight, scale);
        }
        return scaledBufferedImageArray;
        }
    

        public virtual BufferedImage[] createBufferedImage2(BufferedImage[] bufferedImageArray, float percent, bool scale)
        {
        int32 size = ((int32)bufferedImageArray.Count);
        BufferedImage[] scaledBufferedImageArray = new BufferedImage[size];
        BufferedImage bufferedImage = null;
        for (int32 index = 0; index < size; index++)
        {
            bufferedImage = bufferedImageArray[index];
            int32 newWidth = JR.d2i((bufferedImage.getWidth() * percent));
            int32 newHeight = JR.d2i((bufferedImage.getHeight() * percent));
            scaledBufferedImageArray[index] = this.createBufferedImage(bufferedImage, newWidth, newHeight, scale);
        }
        return scaledBufferedImageArray;
        }
    

        public virtual BufferedImage[] createBufferedImage3(BufferedImage[] bufferedImageArray, int32 width, int32 height, bool scale)
        {
        int32 size = ((int32)bufferedImageArray.Count);
        BufferedImage[] scaledBufferedImageArray = new BufferedImage[size];
        for (int32 index = 0; index < size; index++)
        {
            scaledBufferedImageArray[index] = this.createBufferedImage(bufferedImageArray[index], width, height, scale);
        }
        return scaledBufferedImageArray;
        }
    

        public virtual BufferedImage createBufferedImageForSave(BufferedImage bufferedImage, int32 newWidth, int32 newHeight)
        {
        return this.createBufferedImage(bufferedImage, newWidth, newHeight, true);
        }
    

        public virtual BufferedImage createBufferedImage(BufferedImage bufferedImage, int32 newWidth, int32 newHeight, bool scale)
        {
        return this.createBufferedImageAllowTranslate(bufferedImage, newWidth, newHeight, scale, false);
        }
    

        public virtual BufferedImage createBufferedImageAllowTranslate(BufferedImage bufferedImage, int32 newWidth, int32 newHeight, bool scale, bool allowTranslate)
        {
        double width = bufferedImage.getWidth();
        double height = bufferedImage.getHeight();
        double d_newWidth = newWidth;
        double d_newHeight = newHeight;
        double widthRatio = d_newWidth / width;
        double heightRatio = d_newHeight / height;
        double ratioX = 1.0;
        double ratioY = 1.0;
        if (scale)
        {
            ratioX = widthRatio;
            ratioY = heightRatio;
        }
        AffineTransform affineTransform = AffineTransform.getScaleInstance(ratioX, ratioY);
        if ((!(scale)) && allowTranslate)
        {
            double dx = (newWidth - width) / 2;
            double dy = (newHeight - height) / 2;
            affineTransform.translate(dx, dy);
        }
        BufferedImage newBufferedImage = new BufferedImage(newWidth, newHeight, BufferedImage.TYPE_INT_ARGB_PRE);
        Graphics2D graphics = newBufferedImage.createGraphics();
        graphics.drawRenderedImage(bufferedImage, affineTransform);
        return newBufferedImage;
        }
    

        public virtual BufferedImage createBufferedImageWithLargerCanvas(BufferedImage bufferedImage, int32 newWidth, int32 newHeight)
        {
        double width = bufferedImage.getWidth();
        double height = bufferedImage.getHeight();
        double d_newWidth = newWidth;
        double d_newHeight = newHeight;
        double widthRatio = d_newWidth / width;
        double heightRatio = d_newHeight / height;
        int32 dx2 = JR.d2i((newWidth - width));
        int32 dy2 = JR.d2i((newHeight - height));
        int32 dx = (dx2) / 2;
        int32 dy = (dy2) / 2;
        int32 dx4 = (dx2) / 4;
        int32 dy4 = (dy2) / 4;
        BufferedImage newBufferedImage = new BufferedImage(newWidth, newHeight, BufferedImage.TYPE_INT_ARGB_PRE);
        Graphics2D graphics = newBufferedImage.createGraphics();
        graphics.drawImage(bufferedImage, dx4, dy4, null);
        return newBufferedImage;
        }
    

        public virtual BufferedImage convertToBufferedImage(Image toolkitImage)
        {
        if (toolkitImage == null)
        {
            return null;
        }
        BufferedImage bufferedImage = new BufferedImage(toolkitImage.getWidth(null), toolkitImage.getHeight(null), BufferedImage.TYPE_INT_ARGB);
        Graphics2D g2d = bufferedImage.createGraphics();
        g2d.drawImage(toolkitImage, 0, 0, null);
        g2d.dispose();
        return bufferedImage;
        }
    

        public virtual BufferedImage getBufferedImage(Image image)
        {
        BufferedImage bufferedImage = null;
        if (image.isMutable())
        {
            J2SEMutableImage j2seImage = ((J2SEMutableImage)(Object)(image));
            bufferedImage = ((BufferedImage)(Object)(j2seImage.getImage()));
        }
        else
        {
            J2SEImmutableImage j2seImage = ((J2SEImmutableImage)(Object)(image));
            bufferedImage = ((BufferedImage)(Object)(j2seImage.getImage()));
        }
        return bufferedImage;
        }
    

        public virtual String toString(BufferedImage bufferedImage)
        {
        CommonLabels commonLabels = CommonLabels.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(" BufferedImage -");
        stringBuffer.append_(commonLabels.WIDTH_LABEL);
        stringBuffer.appendint(bufferedImage.getWidth());
        stringBuffer.append_(commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint(bufferedImage.getHeight());
        stringBuffer.append_(" Type: ");
        stringBuffer.appendint(bufferedImage.getType());
        return JR.toString(stringBuffer);
        }
    }
}

