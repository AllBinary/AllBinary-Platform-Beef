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

    public class ShowTitleProgressBarRunnable : ProgressRunnable
    {
        public LogUtil logUtil;
        public int32[] FADE_IN_HALF;

        public void jfields_ShowTitleProgressBarRunnable()
        {
            this.logUtil = LogUtil.getInstance();
            this.FADE_IN_HALF = new int32[] (TransistionTypes.getInstance().FADE_IN_TO_HALF_ALPHA, TransistionTypes.getInstance().FADE_IN_FROM_HALF_ALPHA);
        }
    

        public this(Activity midletActivity, ProgressCanvas progressCanvas) : base(midletActivity, progressCanvas)
        {
            this.jfields_ShowTitleProgressBarRunnable();
        
        }
    

        public override void run()
        {
        {
            this.midletActivity.onShowProgress(false, this.FADE_IN_HALF);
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

