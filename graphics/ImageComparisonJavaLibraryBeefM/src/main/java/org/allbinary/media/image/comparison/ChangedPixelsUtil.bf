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

    public class ChangedPixelsUtil
    {
        public const int32 START_X = 0;
        public const int32 START_Y = 0;
        public const int32 OFFSET = 0;
        public const int32 SCAN_SIZE = 0;
        public static int32[] CLEAR_INT_ARRAY;

        static this()
        {
            ChangedPixelsUtil.CLEAR_INT_ARRAY = new int32[1800 * 1600];
        }
    

        public this()
        {
        }
    

        public static BufferedImageCacheable[] generateBufferedImageChacheables(ImageComparisonResult imageComparisonInfo)
        {
        BufferedImageCacheable[] bufferedImageCacheables = null;
        BufferedImage originalBufferedImage = imageComparisonInfo.getBufferedImages()[0];
        bufferedImageCacheables = new BufferedImageCacheable[2];
        BufferedImageInfo bufferedImageInfo = BufferedImageInfoFactory.getInstance(imageComparisonInfo.imageWidth, imageComparisonInfo.imageHeight, originalBufferedImage.getType());
        PoolInterface poolInterface = BufferedImagePoolSingleton.getInstance();
        for (int32 index = 0; index < ((int32)bufferedImageCacheables.Count); index++)
        {
            BufferedImageCacheable bufferedImageCacheable = ((BufferedImageCacheable)(Object)(poolInterface.remove(bufferedImageInfo)));
            bufferedImageCacheables[index] = bufferedImageCacheable;
            bufferedImageCacheables[index].getBufferedImage().setRGB(ChangedPixelsUtil.START_X, ChangedPixelsUtil.START_Y, bufferedImageInfo.getWidth(), bufferedImageInfo.getHeight(), ChangedPixelsUtil.CLEAR_INT_ARRAY, ChangedPixelsUtil.OFFSET, ChangedPixelsUtil.SCAN_SIZE);
        }
        BasicArrayList vector = imageComparisonInfo.getNonMatchingPixelVector();
        int32 size = vector.size();
        for (int32 index = 0; index < size; index++)
        {
            PixelDelta pixelDelta = ((PixelDelta)(Object)(vector.get(index)));
            if (pixelDelta.getColorDelta() == null)
            {
                JSystem.out_.print("ColorDelta");
                JSystem.exit(0);
            }
            bufferedImageCacheables[0].getBufferedImage().setRGB(pixelDelta.getPoint().getX(), pixelDelta.getPoint().getY(), pixelDelta.getColorDelta().getRgb1());
            bufferedImageCacheables[1].getBufferedImage().setRGB(pixelDelta.getPoint().getX(), pixelDelta.getPoint().getY(), pixelDelta.getColorDelta().getRgb2());
        }
        return bufferedImageCacheables;
        }
    }
}

