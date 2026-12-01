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

    public class OperatingSystems
    {
        public String LINUX;
        public String WINDOWS;
        public String SOLARIS;
        public String WINDOWS2000;
        public String WINDOWS_NT;
        public String WINDOWS_10;
        public String WINDOWS_11;
        public String WINDOWS_VISTA;
        public String WINDOWS_XP;
        public String ANDROID;
        public String HARMONY;
        public bool unknownSpecificOSAllowed;
        public static OperatingSystems instance;

        static this()
        {
            OperatingSystems.instance = new OperatingSystems();
        }

        public void jfields_OperatingSystems()
        {
            this.LINUX = "Linux";
            this.WINDOWS = "Windows";
            this.SOLARIS = "Solaris";
            this.WINDOWS2000 = "Windows 2000";
            this.WINDOWS_NT = "Windows NT";
            this.WINDOWS_10 = "Windows 10";
            this.WINDOWS_11 = "Windows 11";
            this.WINDOWS_VISTA = "Windows Vista";
            this.WINDOWS_XP = "Windows XP";
            this.ANDROID = this.LINUX;
            this.HARMONY = "HarmonyOS";
            this.unknownSpecificOSAllowed = true;
        }
    

        public this()
        {
            this.jfields_OperatingSystems();
        }
    

        public virtual bool isUnknownSpecificOSAllowed()
        {
        return this.unknownSpecificOSAllowed;
        }
    

        public virtual void setUnknownSpecificOSAllowed(bool aUnknownSpecificOSAllowed)
        {
        this.unknownSpecificOSAllowed = aUnknownSpecificOSAllowed;
        }
    

        public static OperatingSystems getInstance()
        {
        return OperatingSystems.instance;
        }
    }
}

