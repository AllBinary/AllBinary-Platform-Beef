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

    public class CanvasTrimUtil
    {
        public LogUtil logUtil;
        public StringUtil stringUtil;
        public static CanvasTrimUtil instance;

        static this()
        {
            CanvasTrimUtil.instance = new CanvasTrimUtil();
        }

        public this()
        {
            this.jfields_CanvasTrimUtil();
        }

        public void jfields_CanvasTrimUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.stringUtil = StringUtil.getInstance();
        }
    

        public static CanvasTrimUtil getInstance()
        {
        return CanvasTrimUtil.instance;
        }
    

        public virtual void process(ImageProcessorInput imageProcessorInput, int32 cutCanvasFromLeftReduction, int32 cutCanvasFromTopReduction, int32 cutCanvasFromRightReduction, int32 cutCanvasFromBottomReduction, ImageProcessedVisitor visitor)
        {
        BufferedImage[] bufferedImageArray = imageProcessorInput.getBufferedImageArray();
        BufferedImage[] subBufferedImageArray = new BufferedImage[((int32)bufferedImageArray.Count)];
        int32 size = ((int32)bufferedImageArray.Count);
        BufferedImage bufferedImage = null;
        for (int32 index = 0; index < size; index++)
        {
            bufferedImage = bufferedImageArray[index];
            subBufferedImageArray[index] = bufferedImage.getSubimage(cutCanvasFromLeftReduction, cutCanvasFromTopReduction, (bufferedImage.getWidth() - cutCanvasFromLeftReduction) - cutCanvasFromRightReduction, (bufferedImage.getHeight() - cutCanvasFromTopReduction) - cutCanvasFromBottomReduction);
            visitor.visit(subBufferedImageArray[index], this.stringUtil.EMPTY_STRING, index);
        }
        }
    }
}

