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

    public class AbeLicenseInterfaceFactory
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public int64 time;
        public bool check;
        public int32 checkPeriod;
        public AbeLicenseInterface abeLicenseInterface;
        public static AbeLicenseInterfaceFactory SINGLETON;

        static this()
        {
            AbeLicenseInterfaceFactory.SINGLETON = new AbeLicenseInterfaceFactory();
        }

        public void jfields_AbeLicenseInterfaceFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.time = 0;
            this.check = false;
            this.checkPeriod = 36000000;
            this.abeLicenseInterface = null;
        }
    

        public static AbeLicenseInterfaceFactory getInstance()
        {
        return AbeLicenseInterfaceFactory.SINGLETON;
        }
    

        public this()
        {
            this.jfields_AbeLicenseInterfaceFactory();
        }
    

        public virtual AbeLicenseInterface getLicenseInstance(AbeClientInformationInterface abeClientInformation)
        {
        if (this.isTimeToGetKey())
        {
            return this.get(abeClientInformation);
        }
        else
        {
            return this.abeLicenseInterface;
        }
        }
    

        public AbeLicenseInterface get(AbeClientInformationInterface abeClientInformation)
        {
        {
            this.logUtil.putF("Getting Keys", this, this.commonStrings.GET);
            this.abeLicenseInterface = AbeNoLicense.getInstance();
            AbeLicenseClient licenseClient = new AbeLicenseClient();
            this.abeLicenseInterface = licenseClient.get(abeClientInformation);
            if (this.abeLicenseInterface != null)
            {
                this.logUtil.putF(JR.cat("Default Key: ", JR.str(this.abeLicenseInterface.getKey(AbeClientInformationData.getInstance().KEY))), this, this.commonStrings.GET);
            }
            return this.abeLicenseInterface;
        }
        if (JR.jcatching)
        {
            JIOException e = (JIOException)(JR.jcaught);
            this.logUtil.put("Licensing IO Error", this, this.commonStrings.GET, e);
            { JR.Throw(new LicensingException("License Server Connection Error")); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put("Licensing Failure", this, this.commonStrings.GET, e);
            { JR.Throw(new LicensingException(JR.cat("Unknown License Failure: ", JR.str(JR.getClass(this))))); return default; }
        }
        }
    

        public bool isTimeToGetKey()
        {
        Calendar calendar = Calendar.getInstance();
        int64 currentTime = calendar.getTimeInMillis();
        if (((((this.abeLicenseInterface == null) || (JR.same(this.abeLicenseInterface, AbeNoLicense.getInstance()))) || (!(this.abeLicenseInterface.hasKey()))) || this.isCheck()) || ((currentTime - this.checkPeriod) > this.time))
        {
            this.abeLicenseInterface = null;
            this.time = currentTime;
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual void setCheck(bool check)
        {
        this.check = check;
        }
    

        public bool isCheck()
        {
        return this.check;
        }
    }
}

