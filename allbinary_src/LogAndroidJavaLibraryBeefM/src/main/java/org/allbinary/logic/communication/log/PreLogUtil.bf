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
        public const String LABEL = "org.allbinary";
    

        public this()
        {
        }
    

        public static void put(String specialMessage, Object anyType, String functionName)
        {
        PreLogUtil.putOE(specialMessage, anyType, functionName, NullUtil.getInstance().NULL_OBJECT);
        }
    

        public static void putOE(String specialMessage, Object anyType, String functionName, Object exception)
        {
        String className = PreLogUtil.LABEL;
        String actualClassName = JR.getClass(anyType);
        if (actualClassName != null)
        {
            className = actualClassName;
        }
        String message = LogFormatUtil.getInstance().get(className, functionName, specialMessage, exception);
        android.util.Log.i(PreLogUtil.LABEL, message);
        }
    

        public static void putS(String specialMessage, String className, String functionName)
        {
        PreLogUtil.putSE(specialMessage, className, functionName, NullUtil.getInstance().NULL_OBJECT);
        }
    

        public static void putSE(String specialMessage, String className, String functionName, Object exception)
        {
        String message = LogFormatUtil.getInstance().get(className, functionName, specialMessage, exception);
        android.util.Log.i(className, message);
        }
    }
}

