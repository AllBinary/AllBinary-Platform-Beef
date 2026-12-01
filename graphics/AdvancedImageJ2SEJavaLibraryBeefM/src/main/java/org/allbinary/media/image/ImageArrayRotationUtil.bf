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

    public class ImageArrayRotationUtil
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public String TOTAL_ANGLE;
        public static ImageArrayRotationUtil instance;

        static this()
        {
            ImageArrayRotationUtil.instance = new ImageArrayRotationUtil();
        }

        public this()
        {
            this.jfields_ImageArrayRotationUtil();
        }

        public void jfields_ImageArrayRotationUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.TOTAL_ANGLE = "totalAngle: ";
        }
    

        public static ImageArrayRotationUtil getInstance()
        {
        return ImageArrayRotationUtil.instance;
        }
    

        public virtual void process(ImageProcessorInput imageProcessorInput, String input, ImageProcessedVisitor visitor)
        {
        Object totalAngle = null;
        if (JR.sameString(input, this.commonStrings.UP))
        {
            totalAngle = JInteger.valueOf(-90);
        }
        else if (JR.sameString(input, this.commonStrings.DOWN))
        {
            totalAngle = JInteger.valueOf(90);
        }
        else
        {
            totalAngle = JInteger.valueOf(input);
        }
        BufferedImage generatedBufferedImage = null;
        BufferedImage[] bufferedImageArray = imageProcessorInput.getBufferedImageArray();
        for (int32 index = 0; index < ((int32)bufferedImageArray.Count); index++)
        {
            this.logUtil.putF(JR.cat(JR.str(this.TOTAL_ANGLE), JR.str(totalAngle)), this, this.commonStrings.RUN);
            generatedBufferedImage = ImageJ2SERotationUtil.getInstance().getRotatedImage(bufferedImageArray[index], JR.intValue(totalAngle));
            visitor.visit(generatedBufferedImage, input, index);
        }
        }
    }
}

