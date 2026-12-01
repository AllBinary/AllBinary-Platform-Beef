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

    public class AbstractInputAutomationWorker : RunnableInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public int64 index;
        public bool running;
        public InputAutomationActionInterface inputAutomationActionInterface;
        public CaptureWorkerInterface captureWorkerInterface;
        public ImageComparisonWorker imageComparisonWorker;
        public MotionRectanglesWorker motionRectanglesWorker;
        public Thread captureThread;

        public void jfields_AbstractInputAutomationWorker()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(InputAutomationActionInterface inputAutomationActionInterface)
        {
            this.jfields_AbstractInputAutomationWorker();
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
    

        public virtual bool isAnyDataWorkerRunning()
        {
        if ((this.captureThread != null) && (((this.captureThread.isAlive() || this.getCaptureWorker().isRunning()) || this.getMotionRectanglesWorker().isRunning()) || this.getImageComparisonWorker().isRunning()))
        {
            return true;
        }
        return false;
        }
    

        public virtual void startDataWorkers()
        {
        if (!(this.isAnyDataWorkerRunning()))
        {
            this.captureThread = new Thread(this.getCaptureWorker());
            this.logUtil.putF(JR.cat("Starting CaptureWorkers - Need more images - Thread State: ", JR.str(JR.toString(this.captureThread.getState()))), this, "startCaptureWorkers");
            this.captureThread.start();
        }
        }
    

        public virtual void waitForDataWorkers()
        {
        while (this.isAnyDataWorkerRunning())
        {
            this.logUtil.putF("Waiting", this, this.commonStrings.RUN);
            Thread.sleep(250);
        }
        }
    

        public virtual void stopDataWorkers()
        {
        this.getCaptureWorker().setRunning(false);
        }
    

        public virtual void process()
        {
        { JR.Throw(new JRuntimeException()); return; }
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
                this.process();
                this.index++;
                this.logUtil.putF(JR.cat(JR.cat(JR.cat(JR.str(CommonLabels.getInstance().ELAPSED), JR.str(timeHelper.getElapsedTNT())), " Index: "), JR.str(this.index)), this, this.commonStrings.RUN);
            }
            this.stopDataWorkers();
            this.waitForDataWorkers();
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.RUN);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
        }
        }
    

        public virtual InputAutomationActionInterface getInputAutomationActionInterface()
        {
        return this.inputAutomationActionInterface;
        }
    

        public virtual void setInputAutomationActionInterface(InputAutomationActionInterface inputAutomationActionInterface)
        {
        this.inputAutomationActionInterface = inputAutomationActionInterface;
        }
    

        public virtual CaptureWorkerInterface getCaptureWorker()
        {
        return this.captureWorkerInterface;
        }
    

        public virtual void setCaptureWorker(CaptureWorkerInterface captureWorkerInterface)
        {
        this.captureWorkerInterface = captureWorkerInterface;
        }
    

        public virtual ImageComparisonWorker getImageComparisonWorker()
        {
        return this.imageComparisonWorker;
        }
    

        public virtual void setImageComparisonWorker(ImageComparisonWorker imageComparisonWorker)
        {
        this.imageComparisonWorker = imageComparisonWorker;
        }
    

        public virtual MotionRectanglesWorker getMotionRectanglesWorker()
        {
        return this.motionRectanglesWorker;
        }
    

        public virtual void setMotionRectanglesWorker(MotionRectanglesWorker motionRectanglesWorker)
        {
        this.motionRectanglesWorker = motionRectanglesWorker;
        }
    }
}

