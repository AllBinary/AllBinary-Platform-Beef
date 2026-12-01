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

    public class AbKeys
    {
        public LogUtil logUtil;
        public static AbKeys instance;

        static this()
        {
            AbKeys.instance = new AbKeys();
        }

        public void jfields_AbKeys()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static AbKeys getInstance()
        {
        return AbKeys.instance;
        }
    

        public this()
        {
            this.jfields_AbKeys();
        }
    

        public virtual String getKey(AbeClientInformationInterface abeClientInformation, String keyName)
        {
        {
            this.logUtil.putF(JR.cat("Getting Key: ", JR.str(keyName)), this, "getKey");
            if ((((JString.compareTo(keyName, "DirectX 8") == 0) || (JString.compareTo(keyName, "DirectX") == 0)) || (JString.compareTo(keyName, "Low Level") == 0)) || (JString.compareTo(keyName, "System Drivers") == 0))
            {
                return "Temp For Input Library";
            }
            return AbeLicenseInterfaceFactory.getInstance().getLicenseInstance(abeClientInformation).getKey(keyName);
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put("Licensing Failure", this, "getKey()", e);
            { JR.Throw(new LicensingException("Unknown License Failure")); return default; }
        }
        }
    }
}

