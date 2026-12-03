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

    public class MotionRectanglesWorker : BasicEventHandler, ImageComparisonResultsListener
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public BasicArrayList imageComparisonInfoVector;
        public MotionRectangleConstraintsInterface motionRectangleConstraintsInterface;
        public int64 index;
        public bool running;

        public void jfields_MotionRectanglesWorker()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.imageComparisonInfoVector = new BasicArrayListD();
        }
    

        public this(MotionRectangleConstraintsInterface motionRectangleConstraintsInterface)
        {
            this.jfields_MotionRectanglesWorker();
        this.motionRectangleConstraintsInterface = motionRectangleConstraintsInterface;
        }
    

        public virtual void onImageComparisonResultsEvent(ImageComparisonResultsEvent imageComparisonResultsEvent)
        {
        this.imageComparisonInfoVector.add(imageComparisonResultsEvent);
        this.run();
        }
    

        public virtual void onEvent(AllBinaryEventObject allBinaryEventObject)
        {
        this.onImageComparisonResultsEvent(((ImageComparisonResultsEvent)(Object)(allBinaryEventObject)));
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
            timeHelper.setStartTimeTNT();
            ImageComparisonResultsEvent imageComparisonResultsEvent = ((ImageComparisonResultsEvent)(Object)(this.imageComparisonInfoVector.get(0)));
            ImageComparisonResult imageComparisonInfo = ((ImageComparisonResult)(Object)(imageComparisonResultsEvent.getImageComparisonResult()));
            this.logUtil.putF(JR.toString(imageComparisonInfo), this, this.commonStrings.RUN);
            AllMotionRectangles allMotionRectangles = new AllMotionRectangles(imageComparisonInfo);
            AllMotionRectanglesResultsCacheSingleton.getInstance().add(new MotionRectanglesResultsFrameCacheable(allMotionRectangles, imageComparisonInfo.getFrameTwo()));
            ConsolidateMotionRectangles consolidatedMotionRectangles = new ConsolidateMotionRectangles(allMotionRectangles);
            ConsolidatedMotionRectanglesResultsCacheSingleton.getInstance().add(new MotionRectanglesResultsFrameCacheable(consolidatedMotionRectangles, imageComparisonInfo.getFrameTwo()));
            ConstrainedMotionRectangles constrainedMotionRectangles = new ConstrainedMotionRectangles(this.motionRectangleConstraintsInterface, consolidatedMotionRectangles);
            constrainedMotionRectangles.applyMotionRectangleConstraints(consolidatedMotionRectangles);
            ConstrainedMotionRectanglesResultsCacheSingleton.getInstance().add(new MotionRectanglesResultsFrameCacheable(constrainedMotionRectangles, imageComparisonInfo.getFrameTwo()));
            this.fireEvent(new MotionRectanglesResultsEvent(this, imageComparisonInfo.getFrameTwo(), ((MotionRectangles)(Object)(constrainedMotionRectangles))));
            this.imageComparisonInfoVector.remove(imageComparisonResultsEvent);
            this.index++;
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

