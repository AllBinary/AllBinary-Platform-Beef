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

    public class AllBinaryMediaManagerShutdown
    {
        public static AllBinaryMediaManagerShutdown instance;

        static this()
        {
            AllBinaryMediaManagerShutdown.instance = new AllBinaryMediaManagerShutdown();
        }

        public this()
        {
        }
    

        public static void shutdown(SoundsFactoryInterface soundsFactoryInterface)
        {
        LogUtil logUtil = LogUtil.getInstance();
        CommonStrings commonStrings = CommonStrings.getInstance();
        logUtil.putF(commonStrings.START, AllBinaryMediaManagerShutdown.instance, "shutdown");
        AllBinaryMediaManager.shutdown(soundsFactoryInterface);
        }
    }
}

