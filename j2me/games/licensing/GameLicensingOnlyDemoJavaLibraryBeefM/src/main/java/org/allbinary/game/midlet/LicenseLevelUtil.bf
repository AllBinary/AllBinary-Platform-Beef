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

    public class LicenseLevelUtil
    {
        public static LicenseLevelUtil instance;

        static this()
        {
            LicenseLevelUtil.instance = new LicenseLevelUtil();
        }

        public this()
        {
        }
    

        public static LicenseLevelUtil getInstance()
        {
        return LicenseLevelUtil.instance;
        }
    

        public virtual int32 getMaxLevel(int32 maxLevel, int32 demoLevel)
        {
        return demoLevel;
        }
    }
}

