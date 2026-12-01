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

    public class ImageJ2SERotationUtil
    {
        public ImageUtil imageUtil;
        public ImageJ2SEUtil imageJ2SEUtil;
        public double TWO_PIE;
        public static ImageJ2SERotationUtil instance;

        static this()
        {
            ImageJ2SERotationUtil.instance = new ImageJ2SERotationUtil();
        }

        public void jfields_ImageJ2SERotationUtil()
        {
            this.imageUtil = ImageUtil.getInstance();
            this.imageJ2SEUtil = ImageJ2SEUtil.getInstance();
            this.TWO_PIE = 2 * JMath.PI;
        }
    

        public static ImageJ2SERotationUtil getInstance()
        {
        return ImageJ2SERotationUtil.instance;
        }
    

        public this()
        {
            this.jfields_ImageJ2SERotationUtil();
        }
    

        public virtual BufferedImage getRotatedImage(Image bufferedImage, int32 totalAngle)
        {
        return this.getRotatedImageRadians(bufferedImage, (this.TWO_PIE * totalAngle) / 360);
        }
    

        public virtual BufferedImage getRotatedImageRadians(Image bufferedImage, double radians)
        {
        BufferedImage newBufferedImage = this.imageUtil.create(bufferedImage.getWidth(null), bufferedImage.getHeight(null));
        return this.drawRotatedImageRadians(bufferedImage, newBufferedImage, newBufferedImage.createGraphics(), radians);
        }
    

        public BufferedImage drawRotatedImageRadians(Image bufferedImage, BufferedImage newBufferedImage, Graphics2D g, double radians)
        {
        g.rotate(radians, newBufferedImage.getWidth(null) / 2, newBufferedImage.getHeight(null) / 2);
        g.drawImage(bufferedImage, 0, 0, bufferedImage.getWidth(null), bufferedImage.getHeight(null), null);
        g.dispose();
        return newBufferedImage;
        }
    

        public virtual BufferedImage rotateImage(Image bufferedImage, BufferedImage newBufferedImage, int32 totalAngle)
        {
        Graphics2D g = newBufferedImage.createGraphics();
        g.setBackground(this.imageJ2SEUtil.TRANSPARENT_COLOR);
        g.clearRect(0, 0, newBufferedImage.getWidth(), newBufferedImage.getHeight());
        return this.drawRotatedImageRadians(bufferedImage, newBufferedImage, g, (this.TWO_PIE * totalAngle) / 360);
        }
    

        public virtual BufferedImage createRotatedImage(Image bufferedImage, BufferedImage newBufferedImage, int32 totalAngle)
        {
        Graphics2D g = newBufferedImage.createGraphics();
        return this.drawRotatedImageRadians(bufferedImage, newBufferedImage, g, (this.TWO_PIE * totalAngle) / 360);
        }
    

        public virtual BufferedImage[] getRotatedImages(Image bufferedImage, int32 numberOfFrames, int32 totalAngle)
        {
        BufferedImage[] bufferedImageArray = new BufferedImage[numberOfFrames];
        double arc = ((this.TWO_PIE) * totalAngle) / 360;
        int32 size = ((int32)bufferedImageArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            double radians = (arc / size) * index;
            bufferedImageArray[index] = this.getRotatedImageRadians(bufferedImage, radians);
        }
        return bufferedImageArray;
        }
    

        public virtual BufferedImage createSpriteImage(BufferedImage[] bufferedImageArray)
        {
        int32 columns = 9;
        int32 rows = 0;
        int32 size = ((int32)bufferedImageArray.Count);
        if (size < columns)
        {
            columns = size;
        }
        rows = (size / columns);
        if ((size % columns) != 0)
        {
            rows++;
        }
        BufferedImage firstBufferedImage = bufferedImageArray[0];
        BufferedImage bufferedImage = this.imageUtil.create(firstBufferedImage.getWidth(null) * columns, firstBufferedImage.getHeight(null) * rows);
        Graphics2D g = bufferedImage.createGraphics();
        int32 columnIndex = 0;
        int32 rowIndex = 0;
        BufferedImage nextBufferedImage = null;
        for (int32 index = 0; index < size; index++)
        {
            if (((index / 9) != 0) && ((index % 9) == 0))
            {
                rowIndex++;
                columnIndex = 0;
            }
            nextBufferedImage = bufferedImageArray[index];
            g.drawImage(nextBufferedImage, nextBufferedImage.getWidth(null) * columnIndex, nextBufferedImage.getHeight(null) * rowIndex, nextBufferedImage.getWidth(null), nextBufferedImage.getHeight(null), null);
            columnIndex++;
        }
        g.dispose();
        return bufferedImage;
        }
    }
}

