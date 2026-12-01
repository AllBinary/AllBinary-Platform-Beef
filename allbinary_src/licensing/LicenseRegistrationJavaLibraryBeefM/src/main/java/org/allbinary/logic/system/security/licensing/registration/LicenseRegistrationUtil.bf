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

    public class LicenseRegistrationUtil
    {
    

        public this()
        {
        }
    

        public static void process(AbeClientInformationInterface abeClientInformation, String registrationId)
        {
        {
            CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.put(JR.cat(JR.str(CommonLabels.getInstance().START_LABEL), "License Registration"), "LicenseRegistrationUtil", commonStrings.PROCESS);
            RegistrationConfiguration registrationConfiguration = RegistrationConfiguration.getInstance();
            registrationConfiguration.setRegistrationCode(registrationId);
            registrationConfiguration.write();
            ABHashtable hashtable = abeClientInformation.toHashtable();
            hashtable.put(RegistrationConfiguration.getInstance().NAME, registrationId);
            hashtable.put("message", SpecialMessageUtil.getInstance().get());
            new XmlRpcRemoteLicenseRegistrationClient(abeClientInformation).get(hashtable);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            PreLogUtil.putOE("License Registration Exception", "LicenseRegistrationUtil", "License Registration", e);
        }
        }
    }
}

