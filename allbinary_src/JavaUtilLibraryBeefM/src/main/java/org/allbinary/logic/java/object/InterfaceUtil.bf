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

    public class InterfaceUtil
    {
    

        public this()
        {
        }
    

        public static String viewAll(String myClass, String lineBreak)
        {
        StringMaker stringBuffer = new StringMaker();
        String[] interfaces = myClass.getInterfaces();
        stringBuffer.append_(lineBreak);
        stringBuffer.append_("Interfaces: ");
        stringBuffer.append_(lineBreak);
        for (int32 index = 0; index < ((int32)interfaces.Count); index++)
        {
            stringBuffer.append_("Interface: ");
            stringBuffer.append_(interfaces[index].getName());
            stringBuffer.append_(lineBreak);
        }
        return JR.toString(stringBuffer);
        }
    

        public static String getClass(String interfaceName, String[] interfaces)
        {
        if (((interfaceName != null) && (interfaces != null)) && (((int32)interfaces.Count) > 0))
        {
            for (int32 index = 0; index < ((int32)interfaces.Count); index++)
            {
                if (JString.indexOf(interfaces[index].getName(), interfaceName) >= 0)
                {
                    return interfaces[index];
                }
            }
        }
        return null;
        }
    

        public static bool isImplemented(String clazz, Object anyType)
        {
        String[] classes = JR.getClass(anyType).getInterfaces();
        for (int32 index = 0; index < ((int32)classes.Count); index++)
        {
            if (JString.compareTo(clazz, classes[index].getName()) == 0)
            {
                return true;
            }
        }
        return false;
        }
    

        public static bool isImplemented(String className, Object anyType)
        {
        String[] classes = JR.getClass(anyType).getInterfaces();
        for (int32 index = 0; index < ((int32)classes.Count); index++)
        {
            if (JString.indexOf(classes[index].getName(), className) == 0)
            {
                return true;
            }
        }
        return false;
        }
    

        public static String isImplementedView(String clazz, Object anyType)
        {
        StringMaker stringBuffer = new StringMaker();
        String[] classes = JR.getClass(anyType).getInterfaces();
        stringBuffer.append_("isImplementedView: \n");
        for (int32 index = 0; index < ((int32)classes.Count); index++)
        {
            stringBuffer.append_(clazz);
            stringBuffer.append_(" should be = ");
            stringBuffer.append_(classes[index].getName());
            stringBuffer.append_(classes[index].getName());
            stringBuffer.append_(CommonSeps.getInstance().NEW_LINE);
        }
        return JR.toString(stringBuffer);
        }
    }
}

