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

    public class PreLogUtil
    {
        public const String LOG_SUCCESS = "org.allbinary: ";
    

        public this()
        {
        }
    

        public static void put(String specialMessage, Object anyType, String functionName)
        {
        PreLogUtil.putOE(specialMessage, anyType, functionName, NullUtil.getInstance().NULL_OBJECT);
        }
    

        public static void putOE(String specialMessage, Object anyType, String functionName, Object exception)
        {
        String className = CommonStrings.getInstance().EMPTY;
        if (JR.getClass(anyType) != null)
        {
            className = JString.newString(JR.getClass(anyType));
        }
        String message = LogFormatUtil.getInstance().get(className, functionName, specialMessage, exception);
        JSystem.out_.print(PreLogUtil.LOG_SUCCESS);
        JSystem.out_.println(message);
        }
    

        public static void putS(String specialMessage, String className, String functionName)
        {
        PreLogUtil.putSE(specialMessage, className, functionName, NullUtil.getInstance().NULL_OBJECT);
        }
    

        public static void putSE(String specialMessage, String className, String functionName, Object exception)
        {
        String message = LogFormatUtil.getInstance().get(className, functionName, specialMessage, exception);
        JSystem.out_.print(PreLogUtil.LOG_SUCCESS);
        JSystem.out_.println(message);
        }
    

        public static String getClassName(Object anyType)
        {
        return JR.getClass(anyType);
        }
    }
}

