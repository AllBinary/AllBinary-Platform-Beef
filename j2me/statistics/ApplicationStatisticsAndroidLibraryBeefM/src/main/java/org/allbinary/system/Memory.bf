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

    public class Memory
    {

        public this()
        {
        }
    

        public static String getInfo()
        {
        StringMaker stringBuffer = new StringMaker();
        int64 maxUtilizedMemoryAvailable = Runtime.getRuntime().maxMemory();
        int64 memoryUsed = Runtime.getRuntime().totalMemory();
        stringBuffer.append_("APK Memory: Available: ");
        stringBuffer.appendlong(maxUtilizedMemoryAvailable);
        stringBuffer.append_("/");
        stringBuffer.appendlong(Runtime.getRuntime().maxMemory());
        stringBuffer.append_(" Used: ");
        stringBuffer.appendlong(memoryUsed);
        stringBuffer.append_(" Free: ");
        stringBuffer.appendlong(maxUtilizedMemoryAvailable - memoryUsed);
        stringBuffer.append_("/");
        stringBuffer.appendlong(Runtime.getRuntime().maxMemory() - memoryUsed);
        return JR.toString(stringBuffer);
        }
    }
}

