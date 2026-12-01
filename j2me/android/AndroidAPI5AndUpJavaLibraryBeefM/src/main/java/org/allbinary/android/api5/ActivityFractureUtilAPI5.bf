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

    public class ActivityFractureUtilAPI5 : ActivityFractureUtilAPI1
    {
        public String FEATURE_TOUCHSCREEN_MULTITOUCH;
        public String FEATURE_TOUCHSCREEN;
        public String FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT;
        public static ActivityFractureUtilAPI5 instance5;

        static this()
        {
            ActivityFractureUtilAPI5.instance5 = new ActivityFractureUtilAPI5();
        }

        public this()
        {
            this.jfields_ActivityFractureUtilAPI5();
        }

        public void jfields_ActivityFractureUtilAPI5()
        {
            this.FEATURE_TOUCHSCREEN_MULTITOUCH = "android.hardware.touchscreen.multitouch";
            this.FEATURE_TOUCHSCREEN = "android.hardware.touchscreen";
            this.FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT = "android.hardware.touchscreen.multitouch.distinct";
        }
    

        public static ActivityFractureUtilAPI5 getInstance()
        {
        return ActivityFractureUtilAPI5.instance5;
        }
    

        public override void process(Activity activity)
        {
        TouchScreenFactory touchScreenFactory = TouchScreenFactory.getInstance();
        TouchScreenTypeFactory touchScreenTypeFactory = TouchScreenTypeFactory.getInstance();
        touchScreenFactory.setTouch(this.isTouch(activity));
        touchScreenFactory.setMultiTouch(this.isMultiTouch(activity));
        touchScreenFactory.setMultiTouchDistinct(this.isMultiTouchDistinct(activity));
        touchScreenTypeFactory.update(activity);
        CommonStrings commonStrings = CommonStrings.getInstance();
        PreLogUtil.put(JR.toString(touchScreenFactory), this, commonStrings.PROCESS);
        }
    

        public bool isTouch(Activity activity)
        {
        return this.isFeature(activity, this.FEATURE_TOUCHSCREEN);
        }
    

        public bool isMultiTouch(Activity activity)
        {
        return this.isFeature(activity, this.FEATURE_TOUCHSCREEN_MULTITOUCH);
        }
    

        public bool isMultiTouchDistinct(Activity activity)
        {
        return this.isFeature(activity, this.FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT);
        }
    

        public bool isFeature(Activity activity, String property)
        {
        return activity.getPackageManager().hasSystemFeature(property);
        }
    }
}

