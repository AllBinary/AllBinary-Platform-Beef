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
        public String ISREADY;
        public String COMPLETE;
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
            this.ISREADY = "isReady";
            this.COMPLETE = "Image loading complete for: ";
        }
    

        public static ImageCompleteUtil getInstance()
        {
        return ImageCompleteUtil.instance;
        }
    

        public virtual void waitForImage(Image image, String name)
        {
        }
    

        public virtual bool isReady(Image image, String name, TimeDelayHelper timeDelayHelper)
        {
        PlaynImage playnImage = ((PlaynImage)(Object)(image));
        CoreImage playnCoreImage = ((CoreImage)(Object)(playnImage.getImage()));
        if ((!(playnCoreImage.isReady())) || ((playnCoreImage.width() + playnCoreImage.height()) <= 0))
        {
            this.handleTimeout(name);
            return false;
        }
        if (!(image.isReady()))
        {
            image.init(image.getImage());
            if (!(image.isReady()))
            {
                PreLogUtil.put(JR.cat("Waiting for Not Ready Image: ", JR.str(image.getName())), this, this.ISREADY);
            }
        }
        CommonStrings commonStrings = CommonStrings.getInstance();
        PreLogUtil.put(JR.cat(JR.str(this.COMPLETE), JR.str(image.getName())), this, commonStrings.SUCCESS);
        return true;
        }
    

        public virtual void handleTimeout(String name)
        {
        }
    

        public virtual void waitForAll()
        {
        }
    }
}

