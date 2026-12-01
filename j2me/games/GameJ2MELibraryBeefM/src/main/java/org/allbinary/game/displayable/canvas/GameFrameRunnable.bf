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

    public class GameFrameRunnable : GameRunnable
    {
        public LogUtil logUtil;
        public GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton;
        public AllBinaryGameCanvas allBinaryGameCanvas;
        public GameTickTimeDelayHelper gameTickTimeDelayHelper;

        public void jfields_GameFrameRunnable()
        {
            this.logUtil = LogUtil.getInstance();
            this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
            this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
        }
    

        public this(AllBinaryGameCanvas allBinaryGameCanvas)
        {
            this.jfields_GameFrameRunnable();
        this.allBinaryGameCanvas = allBinaryGameCanvas;
        }
    

        public override void run()
        {
        {
            AllBinaryGameCanvas allBinaryGameCanvas = this.allBinaryGameCanvas;
            allBinaryGameCanvas.getLoopTimeHelperP().setStartTime(this.gameTickTimeDelayHelper.setStartTime());
            this.gameTickDisplayInfoSingleton.update();
            allBinaryGameCanvas.processGame();
            if ((!(allBinaryGameCanvas.isRunning())) || allBinaryGameCanvas.isPaused())
            {
                allBinaryGameCanvas.notifyDonePainting();
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
        }
        }
    }
}

