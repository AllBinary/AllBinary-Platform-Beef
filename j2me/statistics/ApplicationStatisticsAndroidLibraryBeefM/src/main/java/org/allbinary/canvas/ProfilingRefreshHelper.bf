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

    public class ProfilingRefreshHelper : AndroidGameStatistics
    {
        public bool firstTime;
        public int32 bestFrameProcessingTime;
        public int32 worstFrameProcessingTime;
        public int64 frameProcessingTimeElapsed;
        public static ProfilingRefreshHelper instance;

        static this()
        {
            ProfilingRefreshHelper.instance = new ProfilingRefreshHelper();
        }

        public void jfields_ProfilingRefreshHelper()
        {
            this.firstTime = true;
        }
    

        public static AndroidGameStatistics getInstance()
        {
        return ProfilingRefreshHelper.instance;
        }
    

        public this()
        {
            this.jfields_ProfilingRefreshHelper();
        }
    

        public override void initView(View view)
        {
        base.initView(view);
        this.frameProcessingTimeElapsed = this.getTimeDelayHelper().getStartTime();
        this.bestFrameProcessingTime = JInteger.MAX_VALUE;
        this.worstFrameProcessingTime = 0;
        }
    

        public override void nextFrame()
        {
        this.frameProcessingTimeElapsed = JSystem.currentTimeMillis() - this.frameProcessingTimeElapsed;
        if (this.firstTime != true)
        {
            if (this.frameProcessingTimeElapsed > this.worstFrameProcessingTime)
            {
                this.worstFrameProcessingTime = ((int32)(this.frameProcessingTimeElapsed));
            }
            if (this.frameProcessingTimeElapsed < this.bestFrameProcessingTime)
            {
                this.bestFrameProcessingTime = ((int32)(this.frameProcessingTimeElapsed));
            }
        }
        else
        {
            this.firstTime = false;
        }
        base.nextFrame();
        }
    

        public override String toString()
        {
        return JR.toString(new StringMaker().append_(base.toString()).append_(" Worst: ").appendint(this.worstFrameProcessingTime).append_(" Best: ").appendint(this.bestFrameProcessingTime));
        }
    }
}

