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

    public class SaveMotionRectanglesResultsWorker : MotionRectanglesResultsListener
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public bool running;
        public BasicArrayList motionRectanglesVector;

        public void jfields_SaveMotionRectanglesResultsWorker()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_SaveMotionRectanglesResultsWorker();
        this.motionRectanglesVector = new BasicArrayListD();
        }
    

        public virtual BasicArrayList getMotionRectanglesVector()
        {
        return this.motionRectanglesVector;
        }
    

        public virtual void onMotionRectanglesImageComparisonResultsEvent(MotionRectanglesResultsEvent motionRectanglesResultsEvent)
        {
        this.getMotionRectanglesVector().add(motionRectanglesResultsEvent);
        this.run();
        }
    

        public virtual void onEvent(AllBinaryEventObject allBinaryEventObject)
        {
        this.onMotionRectanglesImageComparisonResultsEvent(((MotionRectanglesResultsEvent)(Object)(allBinaryEventObject)));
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
            MotionRectanglesResultsEvent motionRectanglesResultsEvent = ((MotionRectanglesResultsEvent)(Object)(this.getMotionRectanglesVector().get(0)));
            MotionRectangles motionRectangles = motionRectanglesResultsEvent.getMotionRectangles();
            new MotionRectanglesImageInputOutput().save(motionRectangles, motionRectanglesResultsEvent.getFrame());
            this.getMotionRectanglesVector().remove(motionRectangles);
            this.logUtil.putF(JR.cat(JR.str(CommonLabels.getInstance().ELAPSED), JR.str(timeHelper.getElapsedTNT())), this, this.commonStrings.RUN);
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

