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

    public class AbeNoLicense : AbeLicenseInterface
    {
        public BasicArrayList serverVector;
        public static AbeNoLicense abeNoLicense;

        static this()
        {
            AbeNoLicense.abeNoLicense = new AbeNoLicense();
        }

        public void jfields_AbeNoLicense()
        {
            this.serverVector = new BasicArrayListD();
        }
    

        public this()
        {
            this.jfields_AbeNoLicense();
        }
    

        public static AbeNoLicense getInstance()
        {
        return AbeNoLicense.abeNoLicense;
        }
    

        public virtual bool hasKey()
        {
        return false;
        }
    

        public virtual String getKey(String keyName)
        {
        return StringUtil.getInstance().EMPTY_STRING;
        }
    

        public virtual String getLicenseId()
        {
        return StringUtil.getInstance().EMPTY_STRING;
        }
    

        public virtual String getSpecial()
        {
        return StringUtil.getInstance().EMPTY_STRING;
        }
    

        public virtual BasicArrayList getServers()
        {
        return this.serverVector;
        }
    

        public virtual bool isValid()
        {
        return false;
        }
    

        public virtual LicenseType getLicenseType()
        {
        return LicenseTypeFactory.getInstance().UNKNOWN;
        }
    }
}

