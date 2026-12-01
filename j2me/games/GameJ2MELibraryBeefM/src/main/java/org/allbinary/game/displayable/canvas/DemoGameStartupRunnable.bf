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

    public class DemoGameStartupRunnable : ABRunnable
    {
        public LogUtil logUtil;
        public DemoCanvas demoCanvas;
        public const int32 TYPE = 4;

        public void jfields_DemoGameStartupRunnable()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(DemoCanvas demoCanvas)
        {
            this.jfields_DemoGameStartupRunnable();
        this.demoCanvas = demoCanvas;
        }
    

        public override void run()
        {
        {
            this.setRunning(true);
            this.demoCanvas.stopGameDemo();
            this.demoCanvas.create();
            this.demoCanvas.start();
            this.setRunning(false);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.setRunning(false);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
        }
        }
    

        public override int32 getType()
        {
        return DemoGameStartupRunnable.TYPE;
        }
    }
}

