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

    public class ShowVirtualKeyboardRunnable : Runnable
    {
        public LogUtil logUtil;
        public Activity activity;

        public void jfields_ShowVirtualKeyboardRunnable()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(Activity activity)
        {
            this.jfields_ShowVirtualKeyboardRunnable();
        this.activity = activity;
        }
    

        public virtual void run()
        {
        {
            InputMethodManager inputMethodManager = ((InputMethodManager)(Object)(this.activity.getSystemService(Context.INPUT_METHOD_SERVICE)));
            ViewCompositeInterface viewCompositeInterface = ((ViewCompositeInterface)(Object)(this.activity));
            if (viewCompositeInterface == null)
            {
                ForcedLogUtil.log("Activity Null", this);
            }
            View view = viewCompositeInterface.getView();
            inputMethodManager.toggleSoftInputFromWindow(view.getWindowToken(), InputMethodManager.SHOW_FORCED, 0);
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

