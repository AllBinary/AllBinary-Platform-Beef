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
        String className = PreLogUtil.getClassName(anyType);
        if (className == null)
        {
            className = CommonStrings.getInstance().EMPTY;
        }
        className = JR.toString(new StringMaker().append_(className).append_(CommonSeps.getInstance().FORWARD_SLASH).append_(StringUtil.getInstance().toString(anyType)));
        String message = LogFormatUtil.getInstance().getS(className, functionName, specialMessage);
        PlayN.getInstance().log().debug(JR.cat(JR.str(PreLogUtil.LOG_SUCCESS), JR.str(message)));
        }
    

        public static void putOE(String specialMessage, Object anyType, String functionName, Object exception)
        {
        String className = PreLogUtil.getClassName(anyType);
        if (className == null)
        {
            className = CommonStrings.getInstance().EMPTY;
        }
        className = JR.toString(new StringMaker().append_(className).append_(CommonSeps.getInstance().FORWARD_SLASH).append_(StringUtil.getInstance().toString(anyType)));
        String message = LogFormatUtil.getInstance().get(className, functionName, specialMessage, exception);
        PlayN.getInstance().log().error(JR.cat(JR.str(PreLogUtil.LOG_SUCCESS), JR.str(message)), ((JThrowable)(Object)(exception)));
        }
    

        public static void putS(String specialMessage, String className, String functionName)
        {
        String message = LogFormatUtil.getInstance().getS(className, functionName, specialMessage);
        PlayN.getInstance().log().debug(JR.cat(JR.str(PreLogUtil.LOG_SUCCESS), JR.str(message)));
        }
    

        public static void putSE(String specialMessage, String className, String functionName, Object exception)
        {
        String message = LogFormatUtil.getInstance().get(className, functionName, specialMessage, exception);
        PlayN.getInstance().log().error(JR.cat(JR.str(PreLogUtil.LOG_SUCCESS), JR.str(message)), ((JThrowable)(Object)(exception)));
        }
    

        public static String getClassName(Object anyType)
        {
            JR.Throw(new JUnsupportedOperationException());
            return default;
        }
    }
}

