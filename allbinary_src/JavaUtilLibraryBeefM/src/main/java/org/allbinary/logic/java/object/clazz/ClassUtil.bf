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

    public class ClassUtil
    {
    

        public this()
        {
        }
    

        public static String viewAll(Object anyType, String lineBreak)
        {
        if (anyType != null)
        {
            return ClassUtil.viewAll(JR.getClass(anyType), lineBreak);
        }
        else
        {
            return "Object Null";
        }
        }
    

        public static String viewAll(String myClass, String lineBreak)
        {
        if (myClass != null)
        {
            StringMaker stringBuffer = new StringMaker();
            String[] classes = myClass.getClasses();
            stringBuffer.append_(lineBreak);
            stringBuffer.append_("Class: ");
            stringBuffer.append_(myClass);
            stringBuffer.append_(" uses ");
            stringBuffer.appendint(((int32)classes.Count));
            stringBuffer.append_(" other classes");
            stringBuffer.append_(lineBreak);
            stringBuffer.append_(lineBreak);
            stringBuffer.append_("Classes: ");
            stringBuffer.append_(lineBreak);
            for (int32 index = 0; index < ((int32)classes.Count); index++)
            {
                stringBuffer.append_("Class: ");
                stringBuffer.append_(classes[index].getName());
                stringBuffer.append_(lineBreak);
            }
            stringBuffer.append_(InterfaceUtil.viewAll(myClass, lineBreak));
            stringBuffer.append_(lineBreak);
            stringBuffer.append_(ConstructorUtil.viewAll(myClass, lineBreak));
            stringBuffer.append_(lineBreak);
            stringBuffer.append_(MethodUtil.viewAll(myClass, lineBreak));
            return JR.toString(stringBuffer);
        }
        else
        {
            return "Class Null";
        }
        }
    }
}

