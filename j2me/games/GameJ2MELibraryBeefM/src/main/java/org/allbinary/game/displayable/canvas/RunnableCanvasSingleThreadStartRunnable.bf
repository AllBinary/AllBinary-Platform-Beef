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

    public class RunnableCanvasSingleThreadStartRunnable : GameRunnable
    {
        public LogUtil logUtil;
        public RunnableCanvas runnableCanvas;

        public void jfields_RunnableCanvasSingleThreadStartRunnable()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(RunnableCanvas demoCanvas)
        {
            this.jfields_RunnableCanvasSingleThreadStartRunnable();
        this.runnableCanvas = demoCanvas;
        }
    

        public override void run()
        {
        {
            this.runnableCanvas.run();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
        }
        }
    

        public override void processLoopSleep()
        {
        this.runnableCanvas.processLoopSleep();
        }
    }
}

