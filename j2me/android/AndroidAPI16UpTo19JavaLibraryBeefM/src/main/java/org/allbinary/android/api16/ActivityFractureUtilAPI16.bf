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

    public class ActivityFractureUtilAPI16 : ActivityFractureUtilAPI5
    {
        public static ActivityFractureUtilAPI16 instance16;

        static this()
        {
            ActivityFractureUtilAPI16.instance16 = new ActivityFractureUtilAPI16();
        }

        public this()
        {
        }
    

        public static ActivityFractureUtilAPI16 getInstance()
        {
        return ActivityFractureUtilAPI16.instance16;
        }
    

        public override void setFullScreen(Activity activity)
        {
        View decorView = activity.getWindow().getDecorView();
        int32 visibility = View.SYSTEM_UI_FLAG_HIDE_NAVIGATION | View.SYSTEM_UI_FLAG_FULLSCREEN;
        decorView.setSystemUiVisibility(visibility);
        }
    }
}

