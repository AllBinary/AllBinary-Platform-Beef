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

    public class AbeClientInformation : ClientInformation
    {
        public LogUtil logUtil;

        public void jfields_AbeClientInformation()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(String name, String version, String specialName, String shortName) : base(name, version, specialName, shortName)
        {
            this.jfields_AbeClientInformation();
        
        }
    

        public override void init()
        {
        {
            this.setOperatingSystemInterface(OperatingSystemFactory.getInstance().getOperatingSystemInstance());
            LicenseInitInfo licenseInitInfo = LicenseInitInfoUtil.getInstance().read();
            this.setLicenseId(licenseInitInfo.getLicenseId());
            this.setLicenseServers(licenseInitInfo.getServerList());
            StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
            if (stringValidationUtil.isEmpty(this.getLicenseId()))
            {
                String NONE = "No License Id";
                this.setLicenseId(NONE);
            }
            CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.put(JR.toString(new StringMaker().append_("Special Name: ").append_(this.getSpecialName())), this, commonStrings.CONSTRUCTOR);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            LogUtil logUtil = LogUtil.getInstance();
            CommonStrings commonStrings = CommonStrings.getInstance();
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
        }
        }
    }
}

