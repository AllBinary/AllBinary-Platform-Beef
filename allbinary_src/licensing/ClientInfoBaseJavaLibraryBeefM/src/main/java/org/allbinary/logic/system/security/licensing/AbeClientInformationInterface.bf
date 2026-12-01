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

    public interface AbeClientInformationInterface
    {
        void init();
        GenericOperatingSystem getOperatingSystemInterface();
        String getName();
        String getSpecialName();
        String getVersion();
        String getLicenseId();
        BasicArrayList getLicenseServers();
        String getLicenseServer(int32 index);
        int32 getNumberOfLicenseServers();
        ABHashtable toHashtable();
        bool isSameId(String alicenseId);
        bool isLargerOrDifferentServerList(BasicArrayList vector);
        bool isHardSale();
        String toShortString();
    }
}

