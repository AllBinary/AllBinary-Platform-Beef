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

    public class ImageComparator
    {
        public ImageComparatorConstraintsInterface imageComparatorConstraintsInterface;
    

        public this(ImageComparatorConstraintsInterface imageComparatorConstraintsInterface)
        {
        this.imageComparatorConstraintsInterface = imageComparatorConstraintsInterface;
        }
    

        public void process(ImageComparisonResult imageComparisonInfo, GPoint point)
        {
        bool isCollsionWithAvoidRectangles = this.imageComparatorConstraintsInterface.isCollisionWithAvoidRectangles(point);
        if (!(isCollsionWithAvoidRectangles))
        {
            int32 rgb1 = imageComparisonInfo.getBufferedImages()[0].getRGB(point.getX(), point.getY());
            int32 rgb2 = imageComparisonInfo.getBufferedImages()[1].getRGB(point.getX(), point.getY());
            AutomaticCacheInterface automaticCacheInterface = ColorCacheFactory.getInstance();
            Object colorInteger = JInteger.valueOf(rgb1);
            ColorCacheable colorCacheable = ((ColorCacheable)(Object)(automaticCacheInterface.get(colorInteger)));
            Color color = colorCacheable.getColor();
            Object colorInteger2 = JInteger.valueOf(rgb2);
            ColorCacheable colorCacheable2 = ((ColorCacheable)(Object)(automaticCacheInterface.get(colorInteger)));
            Color color2 = colorCacheable.getColor();
            if (this.imageComparatorConstraintsInterface.isColorAllowed(0, point, color) || this.imageComparatorConstraintsInterface.isColorAllowed(1, point, color2))
            {
                if (JMath.abs(rgb1 - rgb2) <= imageComparisonInfo.getTolerance())
                {
                    imageComparisonInfo.pixelsThatMatch++;
                }
                else
                {
                    imageComparisonInfo.add(PixelDeltaFactory.getInstance(point.getX(), point.getY(), rgb1, rgb2));
                }
            }
        }
        else
        {
            imageComparisonInfo.pixelsIgnored++;
        }
        }
    

        public virtual ImageComparisonResult compare(BufferedImage bufferedImage1, BufferedImage bufferedImage2, Object frameOne, Object frameTwo, int32 tolerance)
        {
        return this.compare(bufferedImage1, bufferedImage2, frameOne, frameTwo, tolerance, StringUtil.getInstance().EMPTY_STRING);
        }
    

        public virtual ImageComparisonResult compare(BufferedImage bufferedImage1, BufferedImage bufferedImage2, Object frameOne, Object frameTwo, int32 tolerance, String name)
        {
        if ((bufferedImage1 == null) || (bufferedImage2 == null))
        {
            { JR.Throw(new JException("Input images must not be null.")); return default; }
        }
        ImageComparisonResult imageComparisonInfo = new ImageComparisonResult(name, bufferedImage1, bufferedImage2, frameOne, frameTwo, tolerance);
        for (int32 indexY = 0; indexY < imageComparisonInfo.imageHeight; indexY++)
        {
            for (int32 indexX = 0; indexX < imageComparisonInfo.imageWidth; indexX++)
            {
                this.process(imageComparisonInfo, PointFactory.getInstance().createXY(indexX, indexY));
                if (imageComparisonInfo.getNonMatchingPixelVector().size() > this.imageComparatorConstraintsInterface.getMaxNonMatchingPixelDeltas())
                {
                    break;
                }
            }
        }
        return imageComparisonInfo;
        }
    }
}

