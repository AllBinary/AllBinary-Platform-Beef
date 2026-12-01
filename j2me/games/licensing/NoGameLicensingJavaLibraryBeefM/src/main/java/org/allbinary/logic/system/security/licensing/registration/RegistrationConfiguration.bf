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

    public class RegistrationConfiguration
    {
        public String registrationCode;
        public String NAME;
        public static RegistrationConfiguration SINGLETON;

        static this()
        {
            RegistrationConfiguration.SINGLETON = new RegistrationConfiguration();
        }

        public void jfields_RegistrationConfiguration()
        {
            this.registrationCode = "No Registration Code";
            this.NAME = "registrationid";
        }
    

        public this()
        {
            this.jfields_RegistrationConfiguration();
        }
    

        public static RegistrationConfiguration getInstance()
        {
        return RegistrationConfiguration.SINGLETON;
        }
    

        public void read()
        {
        }
    

        public virtual void write()
        {
        }
    

        public override String toString()
        {
        return JR.toString(new StringMaker().append_("Registration Code: ").append_(this.getRegistrationCode()));
        }
    

        public virtual void setRegistrationCode(String registrationCode)
        {
        this.registrationCode = registrationCode;
        }
    

        public virtual String getRegistrationCode()
        {
        return this.registrationCode;
        }
    }
}

