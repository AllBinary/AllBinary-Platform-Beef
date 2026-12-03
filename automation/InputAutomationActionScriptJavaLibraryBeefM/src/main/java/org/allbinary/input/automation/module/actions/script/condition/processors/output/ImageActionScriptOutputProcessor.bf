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

    public class ImageActionScriptOutputProcessor
    {
        public LogUtil logUtil;

        public void jfields_ImageActionScriptOutputProcessor()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_ImageActionScriptOutputProcessor();
        }
    

        public static void process(ImageActionScriptOutputInterface imageActionScriptOutputInterface, Object frame)
        {
        LogUtil logUtil = LogUtil.getInstance();
        CommonStrings commonStrings = CommonStrings.getInstance();
        logUtil.putF(JR.cat("Start - Processing at: ", JR.str(JR.toString(imageActionScriptOutputInterface))), "ImageActionScriptOutputProcessor", commonStrings.PROCESS);
        ImageTypes imageTypes = imageActionScriptOutputInterface.getImageTypes();
        BasicArrayList vector = imageTypes.getVector();
        int32 size = vector.size();
        for (int32 index = 0; index < size; index++)
        {
            InputImageType imageType = ((InputImageType)(Object)(vector.get(index)));
            ImageIOInterface imageIOInterface = InputImageIOInterfaceFactory.getInstance(imageType);
            imageIOInterface.save(frame);
        }
        }
    }
}

