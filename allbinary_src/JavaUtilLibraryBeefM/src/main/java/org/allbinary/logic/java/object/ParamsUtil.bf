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

    public class ParamsUtil
    {
    

        public this()
        {
        }
    

        public static String viewParams(String[] params_)
        {
        if (params_ != null)
        {
            StringMaker stringBuffer = new StringMaker();
            for (int32 index = 0; index < ((int32)params_.Count); index++)
            {
                stringBuffer.append_(" ");
                stringBuffer.append_(params_[index].getName());
            }
            return JR.toString(stringBuffer);
        }
        else
        {
            return "Params Null";
        }
        }
    }
}

