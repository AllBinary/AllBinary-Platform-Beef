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

    public class ActivityFractureUtilAPI1 : ActivityFractureUtil
    {
        public static ActivityFractureUtilAPI1 instance;

        static this()
        {
            ActivityFractureUtilAPI1.instance = new ActivityFractureUtilAPI1();
        }

        public this()
        {
        }
    

        public static ActivityFractureUtilAPI1 getInstance()
        {
        return ActivityFractureUtilAPI1.instance;
        }
    

        public override void process(Activity activity)
        {
        }
    

        public override void setFullScreen(Activity activity)
        {
        activity.getWindow().setFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN, WindowManager.LayoutParams.FLAG_FULLSCREEN);
        }
    }
}

