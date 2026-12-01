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

    public class MethodUtil
    {
    

        public this()
        {
        }
    

        public static String viewAll(String myClass, String lineBreak)
        {
        StringMaker stringBuffer = new StringMaker();
        Method[] method = myClass.getMethods();
        stringBuffer.append_("Methods: ");
        stringBuffer.append_(lineBreak);
        for (int32 index = 0; index < ((int32)method.Count); index++)
        {
            stringBuffer.append_(method[index].getReturnType().getName());
            stringBuffer.append_(" ");
            stringBuffer.append_(method[index].getName());
            stringBuffer.append_("(");
            ParamsUtil.viewParams(method[index].getParameterTypes());
            stringBuffer.append_(")");
            stringBuffer.append_(lineBreak);
        }
        return JR.toString(stringBuffer);
        }
    }
}

