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

    public class SaveCapturedImageWorker : BasicEventHandler, CapturedImageWorkerResultsListener
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public bool running;
        public BasicArrayList capturedImageWorkerResultsEventVector;

        public void jfields_SaveCapturedImageWorker()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.capturedImageWorkerResultsEventVector = new BasicArrayListD();
        }
    

        public this()
        {
            this.jfields_SaveCapturedImageWorker();
        }
    

        public virtual bool isRunning()
        {
        return this.running;
        }
    

        public virtual void setRunning(bool running)
        {
        this.running = running;
        }
    

        public virtual void onCaptureEvent(CapturedImageWorkerResultsEvent capturedImageEvent)
        {
        this.capturedImageWorkerResultsEventVector.add(capturedImageEvent);
        this.run();
        }
    

        public virtual void onEvent(AllBinaryEventObject allBinaryEventObject)
        {
        this.onCaptureEvent(((CapturedImageWorkerResultsEvent)(Object)(allBinaryEventObject)));
        }
    

        public virtual void run()
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.RUN);
            this.setRunning(true);
            TimeDelayHelper timeHelper = new TimeDelayHelper(1000);
            timeHelper.setStartTimeTNT();
            CapturedImageWorkerResultsEvent capturedImageWorkerResultsEvent = (((CapturedImageWorkerResultsEvent)(Object)(this.capturedImageWorkerResultsEventVector.get(0))));
            BufferedImage screenBufferedImage = capturedImageWorkerResultsEvent.getBufferedImage();
            new CapturedImageInputOutput().save(screenBufferedImage, capturedImageWorkerResultsEvent.getFrame());
            this.capturedImageWorkerResultsEventVector.remove(capturedImageWorkerResultsEvent);
            this.logUtil.putF(JR.cat(JR.str(CommonLabels.getInstance().ELAPSED), JR.str(timeHelper.getElapsedTNT())), this, this.commonStrings.RUN);
            this.setRunning(false);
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

