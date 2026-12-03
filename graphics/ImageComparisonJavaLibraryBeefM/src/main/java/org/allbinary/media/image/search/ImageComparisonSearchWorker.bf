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

    public class ImageComparisonSearchWorker : BasicEventHandler, ImageComparisonResultsListener
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public BasicArrayList imageComparisonInfoVector;
        public int64 index;
        public bool running;
        public ImageComparisonSearchConstraintsInterface imageSearchConstraintsInterface;

        public void jfields_ImageComparisonSearchWorker()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(ImageComparisonSearchConstraintsInterface imageSearchConstraintsInterface)
        {
            this.jfields_ImageComparisonSearchWorker();
        this.imageComparisonInfoVector = new BasicArrayListD();
        this.imageSearchConstraintsInterface = imageSearchConstraintsInterface;
        }
    

        public virtual void onImageComparisonResultsEvent(ImageComparisonResultsEvent imageComparisonResultsEvent)
        {
        this.imageComparisonInfoVector.add(imageComparisonResultsEvent.getImageComparisonResult());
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
            ImageComparisonResult imageComparisonInfo = ((ImageComparisonResult)(Object)(this.imageComparisonInfoVector.get(0)));
            this.logUtil.putF(JR.toString(imageComparisonInfo), this, this.commonStrings.RUN);
            BufferedImage latestBufferedImage = imageComparisonInfo.getBufferedImages()[1];
            this.imageComparisonInfoVector.remove(imageComparisonInfo);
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

