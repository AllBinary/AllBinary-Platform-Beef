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

    public class ConstructorUtil
    {
    

        public this()
        {
        }
    

        public static String viewAll(String myClass, String lineBreak)
        {
        StringMaker stringBuffer = new StringMaker();
        Constructor[] constructor = myClass.getConstructors();
        stringBuffer.append_("Constructors: ");
        stringBuffer.append_(lineBreak);
        for (int32 index = 0; index < ((int32)constructor.Count); index++)
        {
            stringBuffer.append_(ConstructorUtil.view(constructor[index], lineBreak));
        }
        return JR.toString(stringBuffer);
        }
    

        public static String view(Constructor constructor, String lineBreak)
        {
        if (constructor != null)
        {
            CommonSeps commonSeps = CommonSeps.getInstance();
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(constructor.getName());
            String[] classes = constructor.getParameterTypes();
            for (int32 index = 0; index < ((int32)classes.Count); index++)
            {
                stringBuffer.append_(commonSeps.SPACE);
                stringBuffer.append_(classes[index].getName());
                stringBuffer.append_(commonSeps.COLON);
                stringBuffer.appendint(index);
            }
            stringBuffer.append_(lineBreak);
            return JR.toString(stringBuffer);
        }
        else
        {
            return "Constructor Null";
        }
        }
    }
}

