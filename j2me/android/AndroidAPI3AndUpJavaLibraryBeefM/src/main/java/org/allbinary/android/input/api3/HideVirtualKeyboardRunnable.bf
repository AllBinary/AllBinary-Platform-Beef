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

    public class HideVirtualKeyboardRunnable : Runnable
    {
        public LogUtil logUtil;
        public Activity activity;

        public void jfields_HideVirtualKeyboardRunnable()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(Activity activity)
        {
            this.jfields_HideVirtualKeyboardRunnable();
        this.activity = activity;
        }
    

        public virtual void run()
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        {
            InputMethodManager inputMethodManager = ((InputMethodManager)(Object)(this.activity.getSystemService(Context.INPUT_METHOD_SERVICE)));
            ViewCompositeInterface viewCompositeInterface = ((ViewCompositeInterface)(Object)(this.activity));
            if (viewCompositeInterface == null)
            {
                ForcedLogUtil.log("Activity Null", this);
            }
            View view = viewCompositeInterface.getView();
            if (view.getWindowToken() == null)
            {
                this.logUtil.putF("Unable to hide virtual keyboard as window token is null - This usually happens during loading when the view is not attached to a window", this, commonStrings.RUN);
                return;
            }
            IBinder token = view.getWindowToken();
            inputMethodManager.hideSoftInputFromWindow(token, 0);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
        }
        }
    }
}

