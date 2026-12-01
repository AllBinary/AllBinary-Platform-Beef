// Generated Code Do Not Modify
//
// AllBinary Open License Version 1
// Copyright (c) 2009 AllBinary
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

    public class ActivityFractureInputUtilFactory
    {

        public this()
        {
        }
    

        public static ActivityFractureUtil getInstance()
        {
        int32 SDK_VERSION = AndroidInfoFactory.getInstance().getVersion();
        if (SDK_VERSION <= 4)
        {
            return ActivityFractureUtilAPI1.getInstance();
        }
        else if (SDK_VERSION <= 15)
        {
            return ActivityFractureUtilAPI5.getInstance();
        }
        else if (SDK_VERSION <= 16)
        {
            return ActivityFractureUtilAPI16.getInstance();
        }
        else
        {
            return ActivityFractureUtilAPI19.getInstance();
        }
        }
    }
}

