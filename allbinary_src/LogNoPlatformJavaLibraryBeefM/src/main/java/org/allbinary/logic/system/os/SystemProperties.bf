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

    public class SystemProperties
    {
        public static SystemProperties instance;

        static this()
        {
            SystemProperties.instance = new SystemProperties();
        }
    

        public static SystemProperties getInstance()
        {
        return SystemProperties.instance;
        }
    

        public this()
        {
        }
    

        public virtual String getName()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual String getArch()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual String getVersion()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual String getUserHomePath()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    }
}

