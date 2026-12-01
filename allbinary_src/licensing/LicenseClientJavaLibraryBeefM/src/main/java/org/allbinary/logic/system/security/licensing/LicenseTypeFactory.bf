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

    public class LicenseTypeFactory
    {
        public LicenseType UNKNOWN;
        public LicenseType DEMO;
        public LicenseType NORMAL;
        public static LicenseTypeFactory instance;

        static this()
        {
            LicenseTypeFactory.instance = new LicenseTypeFactory();
        }

        public this()
        {
            this.jfields_LicenseTypeFactory();
        }

        public void jfields_LicenseTypeFactory()
        {
            this.UNKNOWN = new LicenseType(CommonStrings.getInstance().UNKNOWN);
            this.DEMO = new LicenseType("Demo");
            this.NORMAL = new LicenseType("Normal");
        }
    

        public static LicenseTypeFactory getInstance()
        {
        return LicenseTypeFactory.instance;
        }
    

        public virtual LicenseType getInstance(String name)
        {
        if (JString.compareTo(this.DEMO.getName(), name) == 0)
        {
            return this.DEMO;
        }
        else if (JString.compareTo(this.NORMAL.getName(), name) == 0)
        {
            return this.NORMAL;
        }
        return this.UNKNOWN;
        }
    }
}

