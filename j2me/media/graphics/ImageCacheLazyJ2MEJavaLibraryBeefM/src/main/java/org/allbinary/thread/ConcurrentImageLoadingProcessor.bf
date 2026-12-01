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

    public class ConcurrentImageLoadingProcessor : BaseImageLoadingProcessor
    {
        public LogUtil logUtil;
        public ABRunnable runnable;

        public void jfields_ConcurrentImageLoadingProcessor()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(ImageCache imageCache)
        {
            this.jfields_ConcurrentImageLoadingProcessor();
        this.runnable = new ImageCacheRunnable(imageCache);
        }
    

        public override void runTask()
        {
        if (!(this.runnable.isRunning()))
        {
            ImageThreadPool.getInstance().runTask(this.runnable);
        }
        }
    }

    public class ImageCacheRunnable : ABRunnable
    {
        public ImageCache imageCache;
        

        public this(ImageCache imageCache)
        {
            this.imageCache = imageCache;
        }
        

        public virtual void run()
        {
            LogUtil logUtil = LogUtil.getInstance();
            {
                this.setRunning(true);
                this.imageCache.waitForLoadNow();
                this.imageCache.loadImages();
                this.imageCache.loadRemainingAnimations();
                this.setRunning(false);
                ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
                if (!(progressCanvas.inProgress))
                {
                    progressCanvas.endFromInitialLazyLoadingComplete();
                }
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                this.setRunning(false);
                CommonStrings commonStrings = CommonStrings.getInstance();
                logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            }
        }
    }
}

