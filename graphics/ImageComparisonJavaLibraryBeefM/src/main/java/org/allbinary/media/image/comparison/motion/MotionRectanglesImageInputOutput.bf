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

    public class MotionRectanglesImageInputOutput : ImageIOInterface
    {
        public LogUtil logUtil;
        public int32 NUMBER_OF_IMAGES;

        public void jfields_MotionRectanglesImageInputOutput()
        {
            this.logUtil = LogUtil.getInstance();
            this.NUMBER_OF_IMAGES = 1;
        }
    

        public this()
        {
            this.jfields_MotionRectanglesImageInputOutput();
        }
    

        public virtual void save(Object frame)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        MotionRectanglesResultsFrameCacheable motionRectanglesResultsFrameCacheable = ((MotionRectanglesResultsFrameCacheable)(Object)((((AutomaticCacheInterface)(Object)(AllMotionRectanglesResultsCacheSingleton.getInstance()))).get(frame)));
        if (motionRectanglesResultsFrameCacheable != null)
        {
            MotionRectangles motionRectangles = motionRectanglesResultsFrameCacheable.getMotionRectangles();
            this.save(motionRectangles, frame);
            motionRectanglesResultsFrameCacheable = ((MotionRectanglesResultsFrameCacheable)(Object)((((AutomaticCacheInterface)(Object)(ConsolidatedMotionRectanglesResultsCacheSingleton.getInstance()))).get(frame)));
            motionRectangles = motionRectanglesResultsFrameCacheable.getMotionRectangles();
            this.save(motionRectangles, frame);
            motionRectanglesResultsFrameCacheable = ((MotionRectanglesResultsFrameCacheable)(Object)((((AutomaticCacheInterface)(Object)(ConstrainedMotionRectanglesResultsCacheSingleton.getInstance()))).get(frame)));
            motionRectangles = motionRectanglesResultsFrameCacheable.getMotionRectangles();
            this.save(motionRectangles, frame);
        }
        else
        {
            this.logUtil.putF(JR.cat("No Motion Rectangle Results for Frame: ", JR.str(frame)), this, commonStrings.SAVE);
        }
        }
    

        public virtual void save(MotionRectangles motionRectangles, Object frame)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        StringMaker filePathStringBuffer = new StringMaker();
        filePathStringBuffer.append_(ImageOutputData.SAVE_PATH);
        filePathStringBuffer.append_(LongUtil.fillIn(JR.toString(frame)));
        filePathStringBuffer.append_("_");
        filePathStringBuffer.append_(motionRectangles.getName());
        StringMaker filePathStringBuffer1 = new StringMaker();
        filePathStringBuffer1.append_(JR.toString(filePathStringBuffer));
        filePathStringBuffer1.append_("_1");
        filePathStringBuffer1.append_(MediaDataFactory.getInstance().JPG.getExtension());
        StringMaker filePathStringBuffer2 = new StringMaker();
        filePathStringBuffer2.append_(JR.toString(filePathStringBuffer));
        filePathStringBuffer2.append_("_2");
        filePathStringBuffer2.append_(MediaDataFactory.getInstance().JPG.getExtension());
        StringMaker filePathStringBuffer3 = new StringMaker();
        filePathStringBuffer3.append_(JR.toString(filePathStringBuffer));
        filePathStringBuffer3.append_(MediaDataFactory.getInstance().JPG.getExtension());
        this.logUtil.putF(JR.cat("Motion Image File Path 1: ", JR.str(JR.toString(filePathStringBuffer1))), this, commonStrings.SAVE);
        this.logUtil.putF(JR.cat("Motion Image File Path 2: ", JR.str(JR.toString(filePathStringBuffer2))), this, commonStrings.SAVE);
        this.logUtil.putF(JR.cat("Motion Image File Path 2: ", JR.str(JR.toString(filePathStringBuffer3))), this, commonStrings.SAVE);
        BufferedImageCacheable[] bufferedImageCacheables = new BufferedImageCacheable[this.NUMBER_OF_IMAGES];
        ImageComparisonResult imageComparisonInfo = motionRectangles.getImageComparisonResult();
        BufferedImage originalBufferedImage = imageComparisonInfo.getBufferedImages()[0];
        BufferedImageInfo bufferedImageInfo = BufferedImageInfoFactory.getInstance(imageComparisonInfo.imageWidth, imageComparisonInfo.imageHeight, originalBufferedImage.getType());
        PoolInterface poolInterface = BufferedImagePoolSingleton.getInstance();
        for (int32 index = 0; index < this.NUMBER_OF_IMAGES; index++)
        {
            bufferedImageCacheables[index] = ((BufferedImageCacheable)(Object)(poolInterface.remove(bufferedImageInfo)));
        }
        bufferedImageCacheables[0].getBufferedImage().setData(imageComparisonInfo.getBufferedImages()[1].getData());
        if (this.NUMBER_OF_IMAGES > 1)
        {
            bufferedImageCacheables[1].getBufferedImage().setData(imageComparisonInfo.getBufferedImages()[1].getData());
        }
        Graphics[] bufferedImageGraphicsArray = null;
        bufferedImageGraphicsArray = new Graphics[this.NUMBER_OF_IMAGES];
        for (int32 index = 0; index < this.NUMBER_OF_IMAGES; index++)
        {
            bufferedImageGraphicsArray[index] = bufferedImageCacheables[index].getBufferedImage().getGraphics();
        }
        BasicArrayList rectangelList = motionRectangles.getVector();
        int32 size = rectangelList.size();
        for (int32 index2 = 0; index2 < size; index2++)
        {
            MotionRectangle motionRectangle = ((MotionRectangle)(Object)(rectangelList.get(index2)));
            Rectangle rectangle = motionRectangle.getRectangle();
            for (int32 index = 0; index < this.NUMBER_OF_IMAGES; index++)
            {
                bufferedImageGraphicsArray[index].setColor(Color.ORANGE);
                bufferedImageGraphicsArray[index].drawRect(rectangle.x, rectangle.y, rectangle.width, rectangle.height);
            }
        }
        ImagePersistanceUtil imagePersistanceUtil = ImagePersistanceUtil.getInstance();
        if (this.NUMBER_OF_IMAGES > 1)
        {
            imagePersistanceUtil.saveWithImageIO(JR.toString(filePathStringBuffer1), bufferedImageCacheables[1].getBufferedImage());
        }
        imagePersistanceUtil.saveWithImageIO(JR.toString(filePathStringBuffer2), bufferedImageCacheables[0].getBufferedImage());
        if (this.NUMBER_OF_IMAGES > 2)
        {
            imagePersistanceUtil.saveWithImageIO(JR.toString(filePathStringBuffer3), bufferedImageCacheables[2].getBufferedImage());
        }
        }
    }
}

