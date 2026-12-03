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

    public class ImageComparisonWorker : BasicEventHandler, CapturedImageWorkerResultsListener
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public BasicArrayList bufferedImageVector;
        public ImageComparatorConstraintsInterface imageComparatorConstraintsInterface;
        public ImageComparator imageComparator;
        public bool running;
        public int32 index2;

        public void jfields_ImageComparisonWorker()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.bufferedImageVector = new BasicArrayListD();
        }
    

        public this(ImageComparatorConstraintsInterface imageComparatorConstraintsInterface)
        {
            this.jfields_ImageComparisonWorker();
        this.imageComparatorConstraintsInterface = imageComparatorConstraintsInterface;
        this.imageComparator = new ImageComparator(imageComparatorConstraintsInterface);
        }
    

        public virtual bool isRunning()
        {
        return this.running;
        }
    

        public virtual void setRunning(bool running)
        {
        this.running = running;
        }
    

        public virtual void onCaptureEvent(CapturedImageWorkerResultsEvent capturedImageWorkerResultsEvent)
        {
        this.bufferedImageVector.add(capturedImageWorkerResultsEvent);
        if (this.bufferedImageVector.size() > 1)
        {
            this.run();
        }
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
            if (this.imageComparatorConstraintsInterface.isFrameAllowed(this.index2))
            {
                CapturedImageWorkerResultsEvent[] capturedImageWorkerResultsEvent = new CapturedImageWorkerResultsEvent[2];
                capturedImageWorkerResultsEvent[0] = ((CapturedImageWorkerResultsEvent)(Object)(this.bufferedImageVector.get(0)));
                capturedImageWorkerResultsEvent[1] = ((CapturedImageWorkerResultsEvent)(Object)(this.bufferedImageVector.get(1)));
                if (this.imageComparatorConstraintsInterface.isImageValid(capturedImageWorkerResultsEvent[0].getBufferedImage()) && this.imageComparatorConstraintsInterface.isImageValid(capturedImageWorkerResultsEvent[1].getBufferedImage()))
                {
                    ImageComparisonResult imageComparisonResult = this.imageComparator.compare(capturedImageWorkerResultsEvent[0].getBufferedImage(), capturedImageWorkerResultsEvent[1].getBufferedImage(), capturedImageWorkerResultsEvent[0].getFrame(), capturedImageWorkerResultsEvent[1].getFrame(), 0);
                    Object frame = capturedImageWorkerResultsEvent[1].getFrame();
                    ImageComparisonResultFrameCacheable imageComparisonResultFrameCacheable = new ImageComparisonResultFrameCacheable(imageComparisonResult, frame);
                    ImageComparisonResultCacheSingleton.getInstance().add(imageComparisonResultFrameCacheable);
                    this.fireEvent(new ImageComparisonResultsEvent(this, imageComparisonResult));
                    this.logUtil.putF(JR.toString(new StringMaker().append_("Image Comparison Result: ").append_(JR.toString(imageComparisonResult)).append_(" for frame: ").appendlong(frame)), this, this.commonStrings.RUN);
                }
                else
                {
                    this.logUtil.putF("An Image Was Not Valid: Image Worker Event Processing terminated", this, this.commonStrings.RUN);
                }
            }
            this.bufferedImageVector.remove(0);
            this.index2++;
            String message = JR.toString(new StringMaker().append_("Frame: ").appendint(this.index2).append_(CommonLabels.getInstance().ELAPSED).appendlong(timeHelper.getElapsedTNT()));
            this.logUtil.putF(message, this, this.commonStrings.RUN);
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

