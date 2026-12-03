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

    public class ImageAnalysis
    {
        public LogUtil logUtil;
        public static ImageAnalysis instance;

        static this()
        {
            ImageAnalysis.instance = new ImageAnalysis();
        }

        public void jfields_ImageAnalysis()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static ImageAnalysis getInstance()
        {
        return ImageAnalysis.instance;
        }
    

        public this()
        {
            this.jfields_ImageAnalysis();
        }
    

        public virtual ImageAnalysisResults[] process(BufferedImage[] bufferedImageArray, ColorRangeInterface colorRangeInterface)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(JR.cat(JR.str(CommonLabels.getInstance().START), JR.str(JR.toString(colorRangeInterface))), this, commonStrings.PROCESS);
        ImageAnalysisResults[] imageAnalysisResultsArray = new ImageAnalysisResults[((int32)bufferedImageArray.Count)];
        for (int32 index = 0; index < ((int32)bufferedImageArray.Count); index++)
        {
            imageAnalysisResultsArray[index] = ImageAnalysis.process(bufferedImageArray[index], colorRangeInterface);
        }
        return imageAnalysisResultsArray;
        }
    

        public static ImageAnalysisResults process(BufferedImage bufferedImage, ColorRangeInterface colorRangeInterface)
        {
        ImageAnalysisResults imageAnalysisResults = new ImageAnalysisResults();
        int64 redTotal = 0;
        int64 greenTotal = 0;
        int64 blueTotal = 0;
        for (int32 indexY = 0; indexY < bufferedImage.getHeight(); indexY++)
        {
            for (int32 indexX = 0; indexX < bufferedImage.getWidth(); indexX++)
            {
                Object keyInteger = JInteger.valueOf(bufferedImage.getRGB(indexX, indexY));
                ColorCacheable colorCacheable = ((ColorCacheable)(Object)(ColorCacheFactory.getInstance().get(keyInteger)));
                Color color = colorCacheable.getColor();
                ImageAnalysis.processColorRangeResults(imageAnalysisResults, colorRangeInterface, color);
                ImageAnalysis.processImageColorResults(imageAnalysisResults.getImageColorResults(), colorRangeInterface, color);
                redTotal += color.getRed();
                greenTotal += color.getGreen();
                blueTotal += color.getBlue();
            }
        }
        int64 totalPixels = imageAnalysisResults.getImageColorRangeResults().getTotalPixelsChecked();
        ColorAverage colorAverage = imageAnalysisResults.getImageColorResults().getColorAverage();
        colorAverage.setAvgRed((((float)(redTotal))) / totalPixels);
        colorAverage.setAvgGreen((((float)(greenTotal))) / totalPixels);
        colorAverage.setAvgBlue((((float)(blueTotal))) / totalPixels);
        return imageAnalysisResults;
        }
    

        public static void processColorRangeResults(ImageAnalysisResults imageAnalysisResults, ColorRangeInterface colorRangeInterface, Color color)
        {
        if (colorRangeInterface.isInRange(color))
        {
            imageAnalysisResults.getImageColorRangeResults().addMatchingPixelsChecked();
        }
        else
        {
        }
        imageAnalysisResults.getImageColorRangeResults().addTotalPixelsChecked();
        }
    

        public static void processImageColorResults(ImageColorResults imageColorResults, ColorRangeInterface colorRangeInterface, Color color)
        {
        if (color.getRed() < imageColorResults.getColorRange().getMinRed())
        {
            imageColorResults.getColorRange().setMinRed(color.getRed());
        }
        if (color.getGreen() < imageColorResults.getColorRange().getMinGreen())
        {
            imageColorResults.getColorRange().setMinGreen(color.getGreen());
        }
        if (color.getBlue() < imageColorResults.getColorRange().getMinBlue())
        {
            imageColorResults.getColorRange().setMinBlue(color.getBlue());
        }
        if (color.getRed() > imageColorResults.getColorRange().getMaxRed())
        {
            imageColorResults.getColorRange().setMaxRed(color.getRed());
        }
        if (color.getGreen() > imageColorResults.getColorRange().getMaxGreen())
        {
            imageColorResults.getColorRange().setMaxGreen(color.getGreen());
        }
        if (color.getBlue() > imageColorResults.getColorRange().getMaxBlue())
        {
            imageColorResults.getColorRange().setMaxBlue(color.getBlue());
        }
        }
    }
}

