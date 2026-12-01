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

    public class AdvertisementCampaignData
    {
        public String NAME;
        public String DESCRIPTION;
        public String CONFIG;
        public static AdvertisementCampaignData instance;

        static this()
        {
            AdvertisementCampaignData.instance = new AdvertisementCampaignData();
        }

        public void jfields_AdvertisementCampaignData()
        {
            this.NAME = "ADVERTISEMENTCAMPAIGN_NAME";
            this.DESCRIPTION = "ADVERTISEMENTCAMPAIGN_DESCRIPTION";
            this.CONFIG = "ADVERTISEMENTCAMPAIGN_CONFIG";
        }
    

        public static AdvertisementCampaignData getInstance()
        {
        return AdvertisementCampaignData.instance;
        }
    

        public this()
        {
            this.jfields_AdvertisementCampaignData();
        }
    }
}

