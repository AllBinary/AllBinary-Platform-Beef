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

    public class ImageWaitCompleteUtil : ImageCompleteUtil
    {
        public LogUtil logUtil;
        public TimeDelayHelper timeDelayHelper;
        public TimeDelayHelper allTimeDelayHelper;

        public void jfields_ImageWaitCompleteUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.timeDelayHelper = new TimeDelayHelper(18000);
            this.allTimeDelayHelper = new TimeDelayHelper(120000);
        }
    

        public this()
        {
            this.jfields_ImageWaitCompleteUtil();
        }
    

        public override void waitForImage(Image image, String name)
        {
        this.timeDelayHelper.setStartTimeTNT();
        this.waitForATime(image, name, this.timeDelayHelper);
        }
    

        public override void handleTimeout(String name)
        {
        if (this.timeDelayHelper.isTimeTNT())
        {
            { JR.Throw(new JException(JR.cat("isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ", JR.str(name)))); return; }
        }
        }
    

        public void waitForATime(Image image, String name, TimeDelayHelper timeDelayHelper)
        {
        PlaynImage playnImage = ((PlaynImage)(Object)(image));
        CoreImage playnCoreImage = ((CoreImage)(Object)(playnImage.getImage()));
        while ((!(playnCoreImage.isReady())) || ((playnCoreImage.width() + playnCoreImage.height()) <= 0))
        {
            if (timeDelayHelper.isTimeTNT())
            {
                { JR.Throw(new JException(JR.cat("waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ", JR.str(name)))); return; }
            }
        }
        if (!(image.isReady()))
        {
            image.init(image.getImage());
        }
        }
    

        public override void waitForAll()
        {
        this.allTimeDelayHelper.setStartTimeTNT();
        ABHashtable hashtable = GameFeatureImageCacheFactory.getInstance().getHashtableP();
        Object[] objectArray = HashtableUtil.getInstance().getKeysAsArray(hashtable);
        int32 size = ((int32)objectArray.Count);
        PreLogUtil.put(JR.cat("Image Total: ", JR.str(size)), this, "waitForAll");
        for (int32 index = 0; index < size; index++)
        {
            this.waitForATime(((Image)(Object)(hashtable.get(objectArray[index]))), ((String)(Object)(objectArray[index])), this.allTimeDelayHelper);
        }
        }
    }
}

