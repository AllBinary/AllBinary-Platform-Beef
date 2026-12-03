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

    public class AbeLicenseClient
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public int32 MINSERVERS;

        public void jfields_AbeLicenseClient()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.MINSERVERS = 3;
        }
    

        public this()
        {
            this.jfields_AbeLicenseClient();
        }
    

        public virtual AbeLicenseInterface get(AbeClientInformationInterface abeClientInformation)
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.GET);
            XmlRpcAbeClient xmlRpcAbeLicenseClient = new XmlRpcAbeLicenseRetrievalClient(abeClientInformation);
            AbeLicenseInterface abeLicenseInterface = ((AbeLicenseInterface)(Object)(xmlRpcAbeLicenseClient.get(null)));
            String licenseId = abeLicenseInterface.getLicenseId();
            BasicArrayList servers = abeLicenseInterface.getServers();
            bool isNewLicenseId = false;
            bool isBetterServerList = false;
            StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
            if (stringValidationUtil.isEmpty(abeClientInformation.getLicenseId()) && (!(abeClientInformation.isSameId(licenseId))))
            {
                isNewLicenseId = true;
            }
            if ((servers.size() >= this.MINSERVERS) && abeClientInformation.isLargerOrDifferentServerList(servers))
            {
                isBetterServerList = true;
            }
            if (isBetterServerList || isNewLicenseId)
            {
                LicenseInitInfo initInfo = LicenseInitInfoUtil.getInstance().read();
                initInfo.setLicenseId(licenseId);
                initInfo.setServerList(servers);
                LicenseInitInfoUtil.getInstance().write(initInfo);
                abeClientInformation.init();
            }
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.GET);
            return abeLicenseInterface;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        }
    }
}

