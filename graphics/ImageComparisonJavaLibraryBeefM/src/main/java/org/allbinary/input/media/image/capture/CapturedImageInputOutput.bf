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

    public class CapturedImageInputOutput : ImageIOInterface
    {
        public LogUtil logUtil;

        public this()
        {
            this.jfields_CapturedImageInputOutput();
        }

        public void jfields_CapturedImageInputOutput()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public virtual void save(Object frame)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        BufferedImageFrameCacheable capturedBufferedImageCacheable = (((BufferedImageFrameCacheable)(Object)((((AutomaticCacheInterface)(Object)(CapturedBufferedImagesCacheSingleton.getInstance()))).get(frame))));
        this.logUtil.putF((JR.cat("Saving: ", JR.str(JR.toString(capturedBufferedImageCacheable)))), this, commonStrings.SAVE);
        this.save(capturedBufferedImageCacheable.getBufferedImage(), frame);
        }
    

        public virtual void save(BufferedImage bufferedImage, Object frame)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        ImageUtil imageUtil = ImageUtil.getInstance();
        StringMaker filePathStringBuffer = new StringMaker();
        filePathStringBuffer.append_(ImageOutputData.SAVE_PATH);
        filePathStringBuffer.append_(LongUtil.fillIn(JR.toString(frame)));
        filePathStringBuffer.append_(MediaDataFactory.getInstance().JPG.getExtension());
        String filePath = JR.toString(filePathStringBuffer);
        this.logUtil.putF((JR.cat(JR.cat("Image File Path: ", JR.str(filePath)), JR.str(imageUtil.toString(bufferedImage)))), this, commonStrings.SAVE);
        ImagePersistanceUtil imagePersistanceUtil = ImagePersistanceUtil.getInstance();
        imagePersistanceUtil.saveWithImageIO(filePath, bufferedImage);
        }
    }
}

