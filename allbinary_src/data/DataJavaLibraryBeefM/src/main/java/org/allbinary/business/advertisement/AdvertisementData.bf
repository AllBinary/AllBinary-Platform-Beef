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

    public class AdvertisementData
    {
        public String NAME;
        public String DESCRIPTION;
        public static AdvertisementData instance;

        static this()
        {
            AdvertisementData.instance = new AdvertisementData();
        }

        public void jfields_AdvertisementData()
        {
            this.NAME = "ADVERTISEMENT_NAME";
            this.DESCRIPTION = "ADVERTISEMENT_DESCRIPTION";
        }
    

        public static AdvertisementData getInstance()
        {
        return AdvertisementData.instance;
        }
    

        public this()
        {
            this.jfields_AdvertisementData();
        }
    }
}

