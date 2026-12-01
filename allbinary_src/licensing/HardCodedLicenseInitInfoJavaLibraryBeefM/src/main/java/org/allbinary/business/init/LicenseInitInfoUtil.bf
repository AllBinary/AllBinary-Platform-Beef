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

    public class LicenseInitInfoUtil
    {
        public String INITFILENAME;
        public String ABOUT;
        public String PRIVACY_POLICY;
        public String OFFICIAL_ALLBINARY_SERVICES_SERVER;
        public static LicenseInitInfoUtil instance;

        static this()
        {
            LicenseInitInfoUtil.instance = new LicenseInitInfoUtil();
        }

        public void jfields_LicenseInitInfoUtil()
        {
            this.INITFILENAME = "licenseinitdata.dat";
            this.ABOUT = "about";
            this.PRIVACY_POLICY = "privacy_policy";
            this.OFFICIAL_ALLBINARY_SERVICES_SERVER = "https://services.allbinary.com/LicServ/serverssl.php";
        }
    

        public static LicenseInitInfoUtil getInstance()
        {
        return LicenseInitInfoUtil.instance;
        }
    

        public virtual void setFilePath(String filePath)
        {
        }
    

        public this()
        {
            this.jfields_LicenseInitInfoUtil();
        }
    

        public virtual void write(LicenseInitInfo initData)
        {
        }
    

        public virtual LicenseInitInfo read()
        {
        return this.readAgain(0);
        }
    

        public virtual LicenseInitInfo readAgain(int32 initializeCounter)
        {
        LicenseInitInfo licenseInitInfo = new LicenseInitInfo();
        licenseInitInfo.clearServers();
        licenseInitInfo.addServer(this.OFFICIAL_ALLBINARY_SERVICES_SERVER);
        return licenseInitInfo;
        }
    }
}

