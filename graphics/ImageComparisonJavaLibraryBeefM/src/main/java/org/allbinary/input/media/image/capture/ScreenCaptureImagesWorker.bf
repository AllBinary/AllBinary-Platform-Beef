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

    public class ScreenCaptureImagesWorker : BasicEventHandler, CaptureWorkerInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public bool running;
        public ScreenScavangerRobot screenScavangerRobot;
        public static int64 index;

        public void jfields_ScreenCaptureImagesWorker()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_ScreenCaptureImagesWorker();
        this.screenScavangerRobot = new ScreenScavangerRobot();
        ScreenCaptureImagesWorker.index = ProcessingFrameIndexFactory.next();
        }
    

        public virtual bool isRunning()
        {
        return this.running;
        }
    

        public virtual void setRunning(bool running)
        {
        this.running = running;
        }
    

        public virtual void setThread(Thread thread)
        {
        }
    

        public virtual void run()
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.RUN);
            this.setRunning(true);
            TimeDelayHelper timeHelper = new TimeDelayHelper(1000);
            while (this.isRunning())
            {
                timeHelper.setStartTimeTNT();
                BufferedImage bufferedImage = this.screenScavangerRobot.getScreenAsBufferedImages()[0];
                Object frame = JR.boxLong(ScreenCaptureImagesWorker.index);
                ScreenCaptureImagesWorker.index++;
                CapturedBufferedImagesCacheSingleton.getInstance().add(new BufferedImageFrameCacheable(bufferedImage, frame));
                CapturedImageWorkerResultsEvent capturedImageEvent = new CapturedImageWorkerResultsEvent(this, frame, bufferedImage);
                this.fireEvent(capturedImageEvent);
                this.logUtil.putF(JR.cat(JR.str(CommonLabels.getInstance().ELAPSED), JR.str(timeHelper.getElapsedTNT())), this, this.commonStrings.RUN);
                this.setRunning(false);
            }
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.RUN);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
        }
        }
    }
}

