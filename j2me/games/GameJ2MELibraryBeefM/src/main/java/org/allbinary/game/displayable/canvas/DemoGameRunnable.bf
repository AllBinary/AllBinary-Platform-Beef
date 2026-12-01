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

    public class DemoGameRunnable : GameRunnable
    {
        public LogUtil logUtil;
        public DemoCanvas demoCanvas;
        public GameTickTimeDelayHelper gameTickTimeDelayHelper;

        public void jfields_DemoGameRunnable()
        {
            this.logUtil = LogUtil.getInstance();
            this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
        }
    

        public this(DemoCanvas demoCanvas)
        {
            this.jfields_DemoGameRunnable();
        this.demoCanvas = demoCanvas;
        }
    

        public override void run()
        {
        {
            this.demoCanvas.getLoopTimeHelperP().setStartTime(this.gameTickTimeDelayHelper.setStartTime());
            this.demoCanvas.processGame();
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
        this.demoCanvas.processLoopSleep();
        }
    }
}

