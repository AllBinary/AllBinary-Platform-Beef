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

    public class AndroidTitleProgressBar : ProgressCanvas
    {
        public ShowTitleProgressBarRunnable showTitleProgressBarRunnable;
        public DismissTitleProgressBarRunnable dismissTitleProgressBarRunnable;
        public TitleProgressBarPortionSetProgressRunnable progressDialogPortionSetProgressRunnable;
        public TitleProgressBarSetProgressRunnable progressDialogSetProgressRunnable;
        public ProgressActivityInterface progressActivity;
        public int32 portion;

        public void jfields_AndroidTitleProgressBar()
        {
            this.showTitleProgressBarRunnable = new ShowTitleProgressBarRunnable(this);
            this.dismissTitleProgressBarRunnable = new DismissTitleProgressBarRunnable(this);
            this.progressDialogPortionSetProgressRunnable = new TitleProgressBarPortionSetProgressRunnable(this);
            this.progressDialogSetProgressRunnable = new TitleProgressBarSetProgressRunnable(this);
            this.progressActivity = NullProgressActivity.NULL_PROGRESS_ACTIVITY;
            this.portion = 0;
        }
    

        public this(String title, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor) : base(title, backgroundBasicColor, foregroundBasicColor)
        {
            this.jfields_AndroidTitleProgressBar();
        
        }
    

        public override void init(ProgressActivityInterface activity)
        {
        this.progressActivity = activity;
        }
    

        public virtual bool isInitialized()
        {
        if (!JR.same(this.progressActivity, NullProgressActivity.NULL_PROGRESS_ACTIVITY))
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public override void start()
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.START_METHOD_NAME);
            base.start();
            this.progressActivity.runOnUiThread(this.showTitleProgressBarRunnable);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.START_METHOD_NAME, e);
        }
        }
    

        public override void end()
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.END_METHOD_NAME);
            this.progressActivity.runOnUiThread(this.dismissTitleProgressBarRunnable);
            base.end();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.END_METHOD_NAME, e);
        }
        }
    

        public override void addPortion(int32 value, String text, int32 index)
        {
        {
            base.addPortion(value, text, index);
            this.portion = value;
            this.progressActivity.runOnUiThread(this.progressDialogPortionSetProgressRunnable);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.ADD_PORTION, e);
        }
        }
    

        public override void addNormalPortion(int32 value, String text)
        {
        {
            base.addNormalPortion(value, text);
            this.portion = value;
            this.progressActivity.runOnUiThread(this.progressDialogPortionSetProgressRunnable);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.ADD_PORTION, e);
        }
        }
    

        public override void setValue(int32 value)
        {
        {
            base.setValue(value);
            this.progressActivity.runOnUiThread(this.progressDialogSetProgressRunnable);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "setValue", e);
        }
        }
    

        public virtual void waitUntilDisplayed()
        {
        }
    

        public override void paint(Graphics graphics)
        {
        }
    }

    public class TitleProgressBarSetProgressRunnable : Runnable
    {
        public AndroidTitleProgressBar androidTitleProgressBar;
        

        public this(AndroidTitleProgressBar androidTitleProgressBar)
        {
            this.androidTitleProgressBar = androidTitleProgressBar;
        }
        

        public override void run()
        {
            LogUtil logUtil = LogUtil.getInstance();
            CommonStrings commonStrings = CommonStrings.getInstance();
            {
                int32 value = JR.d2i(this.androidTitleProgressBar.getValue());
                this.androidTitleProgressBar.progressActivity.onTitleProgressBarSetProgress(value);
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            }
        }
    }

    public class TitleProgressBarPortionSetProgressRunnable : Runnable
    {
        public AndroidTitleProgressBar androidTitleProgressBar;
        

        public this(AndroidTitleProgressBar androidTitleProgressBar)
        {
            this.androidTitleProgressBar = androidTitleProgressBar;
        }
        

        public override void run()
        {
            LogUtil logUtil = LogUtil.getInstance();
            CommonStrings commonStrings = CommonStrings.getInstance();
            {
                int32 value = ((int32)((this.androidTitleProgressBar.getValue() + (this.androidTitleProgressBar.getMaxValue() / this.androidTitleProgressBar.portion))));
                this.androidTitleProgressBar.progressActivity.onTitleProgressBarSetProgress(value);
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            }
        }
    }

    public class ShowTitleProgressBarRunnable : Runnable
    {
        public AndroidTitleProgressBar androidTitleProgressBar;
        

        public this(AndroidTitleProgressBar androidTitleProgressBar)
        {
            this.androidTitleProgressBar = androidTitleProgressBar;
        }
        

        public override void run()
        {
            LogUtil logUtil = LogUtil.getInstance();
            CommonStrings commonStrings = CommonStrings.getInstance();
            {
                int32 maxValue = JR.d2i(this.androidTitleProgressBar.getMaxValue());
                this.androidTitleProgressBar.progressActivity.onShowTitleProgressBar(maxValue, false);
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            }
        }
    }

    public class DismissTitleProgressBarRunnable : Runnable
    {
        public AndroidTitleProgressBar androidTitleProgressBar;
        

        public this(AndroidTitleProgressBar androidTitleProgressBar)
        {
            this.androidTitleProgressBar = androidTitleProgressBar;
        }
        

        public override void run()
        {
            LogUtil logUtil = LogUtil.getInstance();
            CommonStrings commonStrings = CommonStrings.getInstance();
            {
                this.androidTitleProgressBar.progressActivity.onDismissTitleProgressBar();
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            }
        }
    }
}

