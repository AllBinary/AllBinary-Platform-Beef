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

    public class LogFormatUtil
    {
        public static LogFormatUtil instance;

        static this()
        {
            LogFormatUtil.instance = new LogFormatUtil();
        }
    

        public static LogFormatUtil getInstance()
        {
        return LogFormatUtil.instance;
        }
    

        public this()
        {
        }
    

        public virtual String get(String className, String functionName, String specialMessage, Object exception)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual String getS(String className, String functionName, String specialMessage)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual String getO(Object exception)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    }
}

