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

    public class LicenseStrings
    {
        public String LOCKED;
        public static LicenseStrings instance;

        static this()
        {
            LicenseStrings.instance = new LicenseStrings();
        }

        public this()
        {
            this.jfields_LicenseStrings();
        }

        public void jfields_LicenseStrings()
        {
            this.LOCKED = "Demo Locked Feature";
        }
    

        public static LicenseStrings getInstance()
        {
        return LicenseStrings.instance;
        }
    }
}

