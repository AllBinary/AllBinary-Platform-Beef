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

    public class GraphicsAnalysisUtil
    {
        public const int32 MAX = 122;
    

        public this()
        {
        }
    

        public static double getNominator(BufferedImage bufferedImage, Object min_x, Object max_x, Object y)
        {
        for (int32 index = JR.intValue(max_x); index > JR.intValue(min_x); index -= 1)
        {
            Object colorInteger = JInteger.valueOf(bufferedImage.getRGB(index, JR.intValue(y)));
            AutomaticCacheInterface automaticCacheInterface = ColorCacheFactory.getInstance();
            ColorCacheable colorCacheable = ((ColorCacheable)(Object)(automaticCacheInterface.get(colorInteger)));
            Color color = colorCacheable.getColor();
            if (((color.getRed() < GraphicsAnalysisUtil.MAX) && (color.getGreen() < GraphicsAnalysisUtil.MAX)) && (color.getBlue() < GraphicsAnalysisUtil.MAX))
            {
            }
            else
            {
                return index - JR.intValue(min_x);
            }
        }
        return 0;
        }
    }
}

