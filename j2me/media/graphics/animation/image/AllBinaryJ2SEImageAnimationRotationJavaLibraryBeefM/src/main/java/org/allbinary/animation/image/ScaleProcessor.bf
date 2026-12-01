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

    public class ScaleProcessor : ScaleBaseProcessor
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public ImageScaleUtil imageScaleUtil;
        public static ScaleProcessor instanceC;

        static this()
        {
            ScaleProcessor.instanceC = new ScaleProcessor();
        }

        public this()
        {
            this.jfields_ScaleProcessor();
        }

        public void jfields_ScaleProcessor()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.imageScaleUtil = ImageScaleUtil.getInstance();
        }
    

        public static ScaleBaseProcessor getInstance()
        {
        return ScaleProcessor.instanceC;
        }
    

        public override void update(Image originalImage, Image[] originalImageArray, Image[] ximageToShowArray, int32 unused, float scaleX, float scaleY, float maxScaleX, float maxScaleY)
        {
        {
            this.imageScaleUtil.scale2(originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.UPDATE, e);
        }
        }
    }
}

