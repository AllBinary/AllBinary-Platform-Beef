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

    public class ImageCompleteUtil
    {
        public TimeDelayHelper timeDelayHelper;
        public TimeDelayHelper allTimeDelayHelper;
        public static ImageCompleteUtil instance;

        static this()
        {
            ImageCompleteUtil.instance = new ImageCompleteUtil();
        }

        public this()
        {
            this.jfields_ImageCompleteUtil();
        }

        public void jfields_ImageCompleteUtil()
        {
            this.timeDelayHelper = new TimeDelayHelper(18000);
            this.allTimeDelayHelper = new TimeDelayHelper(120000);
        }
    

        public static ImageCompleteUtil getInstance()
        {
        return ImageCompleteUtil.instance;
        }
    

        public virtual void waitForImage(Image image, String name)
        {
        this.timeDelayHelper.setStartTime();
        this.waitForATime(image, name, this.timeDelayHelper);
        }
    

        public virtual bool isReady(Image image, String name, TimeDelayHelper timeDelayHelper)
        {
        PlaynImage playnImage = ((PlaynImage)(Object)(image));
        if ((!(playnImage.getImage().isReady())) && ((playnImage.getImage().width() + playnImage.getImage().height()) == 0))
        {
            if (timeDelayHelper.isTime())
            {
                { JR.Throw(new JException(JR.cat("isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ", JR.str(name)))); return default; }
            }
            return false;
        }
        return true;
        }
    

        public void waitForATime(Image image, String name, TimeDelayHelper timeDelayHelper)
        {
        PlaynImage playnImage = ((PlaynImage)(Object)(image));
        while ((!(playnImage.getImage().isReady())) && ((playnImage.getImage().width() + playnImage.getImage().height()) == 0))
        {
            if (timeDelayHelper.isTime())
            {
                { JR.Throw(new JException(JR.cat("waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ", JR.str(name)))); return; }
            }
        }
        }
    

        public virtual void waitForAll()
        {
        this.allTimeDelayHelper.setStartTime();
        Hashtable hashtable = GameFeatureImageCacheFactory.getInstance().getHashtable();
        Object[] objectArray = HashtableUtil.getInstance().getKeysAsArray(hashtable);
        int32 size = ((int32)objectArray.Count);
        PreLogUtil.put(JR.cat("Total: ", JR.str(size)), this, "waitForAll");
        for (int32 index = 0; index < size; index++)
        {
            this.waitForATime(((Image)(Object)(hashtable.get(objectArray[index]))), ((String)(Object)(objectArray[index])), this.allTimeDelayHelper);
        }
        }
    }
}

