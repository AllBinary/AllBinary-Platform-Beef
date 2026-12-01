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

    public class LongUtil
    {
    

        public this()
        {
        }
    

        public static String fillIn(String end)
        {
        StringMaker frameStringBuffer = new StringMaker();
        if (frameStringBuffer.length() < LongData.MAX_LONG_LENGTH)
        {
            CommonPhoneStrings commonPhoneStrings = CommonPhoneStrings.getInstance();
            int32 size = LongData.MAX_LONG_LENGTH - frameStringBuffer.length();
            for (int32 index = 0; index < size; index++)
            {
                frameStringBuffer.append_(commonPhoneStrings.ZERO);
            }
        }
        frameStringBuffer.append_(end);
        return JR.toString(frameStringBuffer);
        }
    }
}

