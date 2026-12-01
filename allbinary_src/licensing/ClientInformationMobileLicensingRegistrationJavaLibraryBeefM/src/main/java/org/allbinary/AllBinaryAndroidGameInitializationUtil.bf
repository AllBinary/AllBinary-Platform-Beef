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

    public class AllBinaryAndroidGameInitializationUtil
    {

        public this()
        {
        }
    

        public static void init()
        {
        ResourceUtil resourceUtil = ResourceUtil.getInstance();
        AndroidResources androidResources = AndroidResources.getInstance();
        LicenseInitInfoUtil licenseInitInfoUtil = LicenseInitInfoUtil.getInstance();
        resourceUtil.addResource(licenseInitInfoUtil.INITFILENAME, JInteger.valueOf(AndroidResources.raw.licenseinitdata));
        resourceUtil.addResource(PartnerIdentifierFileUtil.getInstance().FILE_NAME, JInteger.valueOf(AndroidResources.raw.partner));
        resourceUtil.addResource(licenseInitInfoUtil.ABOUT, JInteger.valueOf(AndroidResources.raw.about));
        }
    }
}

