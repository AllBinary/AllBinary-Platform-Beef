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

    public class ActivityFractureUtilAPI30 : ActivityFractureUtilAPI5
    {
        public static ActivityFractureUtilAPI30 instance30;

        static this()
        {
            ActivityFractureUtilAPI30.instance30 = new ActivityFractureUtilAPI30();
        }

        public this()
        {
        }
    

        public static ActivityFractureUtilAPI30 getInstance()
        {
        return ActivityFractureUtilAPI30.instance30;
        }
    

        public override void setFullScreen(Activity activity)
        {
        Window window = activity.getWindow();
        WindowInsetsControllerCompat windowInsetsController = WindowCompat.getInsetsController(window, window.getDecorView());
        windowInsetsController.hide(WindowInsetsCompat.Type.systemBars());
        windowInsetsController.setSystemBarsBehavior(WindowInsetsControllerCompat.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE);
        }
    }
}

