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

    public class TitleProgressBarSetProgressRunnable : ProgressRunnable
    {
        public LogUtil logUtil;

        public void jfields_TitleProgressBarSetProgressRunnable()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(Activity midletActivity, ProgressCanvas progressCanvas) : base(midletActivity, progressCanvas)
        {
            this.jfields_TitleProgressBarSetProgressRunnable();
        
        }
    

        public override void run()
        {
        {
            this.midletActivity.onSetProgress(JR.d2i(this.progressCanvas.getValue()), this.progressCanvas.getText());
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

