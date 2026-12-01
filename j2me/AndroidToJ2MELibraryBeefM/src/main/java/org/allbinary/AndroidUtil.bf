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

    public class AndroidUtil
    {
        public static Activity NULL_ACTIVITY;
        public static int32 version;

        static this()
        {
            AndroidUtil.NULL_ACTIVITY = new Activity();
            AndroidUtil.version = JInteger.parseInt(Build.VERSION.SDK);
        }

        public this()
        {
        }
    

        public static bool isMemoryRestrictive()
        {
        if (AndroidUtil.version < 30)
        {
            return true;
        }
        return false;
        }
    

        public static bool isAndroid()
        {
        return true;
        }
    }
}

