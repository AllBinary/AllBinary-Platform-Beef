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
        stringBuffer.append_("Memory: Free: ");
        stringBuffer.appendlong(Runtime.getRuntime().freeMemory());
        stringBuffer.append_(" Max: ");
        stringBuffer.appendlong(Runtime.getRuntime().maxMemory());
        stringBuffer.append_(" Total: ");
        stringBuffer.appendlong(Runtime.getRuntime().totalMemory());
        return JR.toString(stringBuffer);
        }
    }
}

