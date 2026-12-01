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
        public String OS_NAME;
        public String OS_ARCH;
        public String OS_VERSION;
        public String USER_HOME;
        public static SystemProperties instance;

        static this()
        {
            SystemProperties.instance = new SystemProperties();
        }

        public void jfields_SystemProperties()
        {
            this.OS_NAME = "os.name";
            this.OS_ARCH = "os.arch";
            this.OS_VERSION = "os.version";
            this.USER_HOME = "user.home";
        }
    

        public static SystemProperties getInstance()
        {
        return SystemProperties.instance;
        }
    

        public this()
        {
            this.jfields_SystemProperties();
        }
    

        public virtual String getName()
        {
        return JSystem.getProperty(this.OS_NAME);
        }
    

        public virtual String getArch()
        {
        return JSystem.getProperty(this.OS_ARCH);
        }
    

        public virtual String getVersion()
        {
        return JSystem.getProperty(this.OS_VERSION);
        }
    

        public virtual String getUserHomePath()
        {
        return JSystem.getProperty(this.USER_HOME);
        }
    }
}

