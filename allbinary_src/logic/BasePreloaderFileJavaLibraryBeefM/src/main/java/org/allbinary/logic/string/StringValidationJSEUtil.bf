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

    public class StringValidationJSEUtil
    {
    

        public this()
        {
        }
    

        public static bool isBlank(String string_)
        {
        int32 len = JString.length(string_);
        for (int32 i = 0; i < len; i++)
        {
            char16 c = JString.charAt(string_, i);
            if (JCharacter.isWhitespace(c) == false)
            {
                return false;
            }
        }
        return true;
        }
    }
}

