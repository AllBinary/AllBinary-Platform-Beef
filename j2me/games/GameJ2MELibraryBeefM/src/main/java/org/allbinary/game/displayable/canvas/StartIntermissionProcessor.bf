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

    public class StartIntermissionProcessor : Processor
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public AllBinaryGameCanvas gameCanvas;
        public int64 WAIT;

        public void jfields_StartIntermissionProcessor()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.WAIT = 5000;
        }
    

        public this(AllBinaryGameCanvas gameCanvas)
        {
            this.jfields_StartIntermissionProcessor();
        this.gameCanvas = gameCanvas;
        }
    

        public override void process()
        {
        if (this.gameCanvas.getStartIntermissionInterface().getTimeDelayHelper().isElapsedTNT(this.WAIT))
        {
            this.logUtil.putF("Intermission End", this, this.commonStrings.PROCESS);
            this.gameCanvas.getStartIntermissionInterface().setEnabled(false);
        }
        }
    }
}

