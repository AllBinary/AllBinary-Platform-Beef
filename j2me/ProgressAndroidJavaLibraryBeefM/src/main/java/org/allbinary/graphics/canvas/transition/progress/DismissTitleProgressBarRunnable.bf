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

    public class DismissTitleProgressBarRunnable : ProgressRunnable
    {
        public LogUtil logUtil;
        public int32[] ZOOM_OUT_AND_IN;

        public void jfields_DismissTitleProgressBarRunnable()
        {
            this.logUtil = LogUtil.getInstance();
            this.ZOOM_OUT_AND_IN = new int32[] (TransistionTypes.getInstance().ZOOM_OUT, TransistionTypes.getInstance().ZOOM_IN);
        }
    

        public this(Activity midletActivity, ProgressCanvas progressCanvas) : base(midletActivity, progressCanvas)
        {
            this.jfields_DismissTitleProgressBarRunnable();
        
        }
    

        public override void run()
        {
        {
            this.midletActivity.onDismissProgress(this.ZOOM_OUT_AND_IN);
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

