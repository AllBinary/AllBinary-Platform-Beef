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

    public class SavedCaptureImagesWorker : BasicEventHandler, CaptureWorkerInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public bool running;
        public ScreenScavangerRobot screenScavangerRobot;
        public SavedCaptureGenericProfileDataWorkerType savedCaptureGenericProfileDataWorkerType;
        public static int64 index;

        public void jfields_SavedCaptureImagesWorker()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(SavedCaptureGenericProfileDataWorkerType savedCaptureGenericProfileDataWorkerType)
        {
            this.jfields_SavedCaptureImagesWorker();
        this.savedCaptureGenericProfileDataWorkerType = savedCaptureGenericProfileDataWorkerType;
        this.screenScavangerRobot = new ScreenScavangerRobot();
        SavedCaptureImagesWorker.index = ProcessingFrameIndexFactory.next();
        }
    

        public virtual void setThread(Thread thread)
        {
        }
    

        public virtual bool isRunning()
        {
        return this.running;
        }
    

        public virtual void setRunning(bool running)
        {
        this.running = running;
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
                Object frame = JR.boxLong(SavedCaptureImagesWorker.index);
                StringMaker filePathStringBuffer = new StringMaker();
                filePathStringBuffer.append_(this.savedCaptureGenericProfileDataWorkerType.getPath());
                filePathStringBuffer.append_(LongUtil.fillIn(JR.toString(frame)));
                filePathStringBuffer.append_(MediaDataFactory.getInstance().JPG.getExtension());
                String filePath = JR.toString(filePathStringBuffer);
                this.logUtil.putF(JR.cat("Loading Image File Path: ", JR.str(filePath)), this, this.commonStrings.RUN);
                File file = new File(filePath);
                if (file.isFile())
                {
                    BufferedImage bufferedImage = ImageIO.read(file);
                    SavedCaptureImagesWorker.index++;
                    CapturedBufferedImagesCacheSingleton.getInstance().add(new BufferedImageFrameCacheable(bufferedImage, frame));
                    CapturedImageWorkerResultsEvent capturedImageEvent = new CapturedImageWorkerResultsEvent(this, frame, bufferedImage);
                    this.fireEvent(capturedImageEvent);
                }
                else
                {
                    this.logUtil.putF(JR.cat("Could Not Load File: ", JR.str(filePath)), this, this.commonStrings.RUN);
                }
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

