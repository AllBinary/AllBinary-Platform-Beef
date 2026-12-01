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

    public class CanvasExpandUtil
    {
        public LogUtil logUtil;
        public StringUtil stringUtil;
        public static CanvasExpandUtil instance;

        static this()
        {
            CanvasExpandUtil.instance = new CanvasExpandUtil();
        }

        public this()
        {
            this.jfields_CanvasExpandUtil();
        }

        public void jfields_CanvasExpandUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.stringUtil = StringUtil.getInstance();
        }
    

        public static CanvasExpandUtil getInstance()
        {
        return CanvasExpandUtil.instance;
        }
    

        public virtual void process(ImageProcessorInput imageProcessorInput, int32 increaseX, int32 increaseY, ImageProcessedVisitor visitor)
        {
        ImageUtil imageUtil = ImageUtil.getInstance();
        BufferedImage[] bufferedImageArray = imageProcessorInput.getBufferedImageArray();
        BufferedImage[] subBufferedImageArray = new BufferedImage[((int32)bufferedImageArray.Count)];
        int32 size = ((int32)bufferedImageArray.Count);
        BufferedImage bufferedImage = null;
        for (int32 index = 0; index < size; index++)
        {
            bufferedImage = bufferedImageArray[index];
            subBufferedImageArray[index] = imageUtil.createBufferedImage(bufferedImage, bufferedImage.getWidth() + increaseX, bufferedImage.getHeight() + increaseY, false);
            visitor.visit(subBufferedImageArray[index], this.stringUtil.EMPTY_STRING, index);
        }
        }
    }
}

