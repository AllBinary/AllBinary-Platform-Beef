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

    public class ComparisonImageInputOutput : ImageIOInterface
    {
        public LogUtil logUtil;
        public const String ROOT_NAME = "_Changed_";

        public void jfields_ComparisonImageInputOutput()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_ComparisonImageInputOutput();
        }
    

        public virtual void save(Object frame)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        if (frame > 0)
        {
            ImageComparisonResultFrameCacheable imageComparisonResultFrameCacheable = ((ImageComparisonResultFrameCacheable)(Object)((((AutomaticCacheInterface)(Object)(ImageComparisonResultCacheSingleton.getInstance()))).get(frame)));
            if (imageComparisonResultFrameCacheable != null)
            {
                ImageComparisonResult imageComparisonResult = imageComparisonResultFrameCacheable.getImageComparisonResult();
                this.save(imageComparisonResult, imageComparisonResultFrameCacheable.getFrame());
            }
            else
            {
                this.logUtil.putF(JR.cat("Comparison Results Not Available for Output: ", JR.str(frame)), this, commonStrings.SAVE);
            }
        }
        else
        {
            this.logUtil.putF(JR.cat("No Comparison Results: for first frame: ", JR.str(frame)), this, commonStrings.SAVE);
        }
        }
    

        public virtual void save(ImageComparisonResult imageComparisonResult, Object frame)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        StringMaker filePathStringBuffer = new StringMaker();
        filePathStringBuffer.append_(ImageOutputData.SAVE_PATH);
        filePathStringBuffer.append_(LongUtil.fillIn(JR.toString(frame)));
        filePathStringBuffer.append_(ComparisonImageInputOutput.ROOT_NAME);
        StringMaker filePathStringBuffer1 = new StringMaker();
        filePathStringBuffer1.append_(JR.toString(filePathStringBuffer));
        filePathStringBuffer1.append_("_1");
        filePathStringBuffer1.append_(MediaDataFactory.getInstance().JPG.getExtension());
        String filePath1 = JR.toString(filePathStringBuffer1);
        StringMaker filePathStringBuffer2 = new StringMaker();
        filePathStringBuffer2.append_(JR.toString(filePathStringBuffer));
        filePathStringBuffer2.append_("_2");
        filePathStringBuffer2.append_(MediaDataFactory.getInstance().JPG.getExtension());
        String filePath2 = JR.toString(filePathStringBuffer2);
        BufferedImageCacheable[] bufferedImageCacheables = ChangedPixelsUtil.generateBufferedImageChacheables(imageComparisonResult);
        this.logUtil.putF(JR.cat("Comparison Image File Path 1: ", JR.str(filePath1)), this, commonStrings.SAVE);
        this.logUtil.putF(JR.cat("Comparison Image File Path 2: ", JR.str(filePath2)), this, commonStrings.SAVE);
        BufferedImage[] bufferedImageArray = new BufferedImage[2];
        bufferedImageArray[0] = bufferedImageCacheables[0].getBufferedImage();
        bufferedImageArray[1] = bufferedImageCacheables[1].getBufferedImage();
        ImagePersistanceUtil imagePersistanceUtil = ImagePersistanceUtil.getInstance();
        imagePersistanceUtil.saveWithImageIO(filePath1, bufferedImageArray[0]);
        imagePersistanceUtil.saveWithImageIO(filePath2, bufferedImageArray[1]);
        }
    }
}

