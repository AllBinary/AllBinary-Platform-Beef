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

    public class AdvertisementAreaData
    {
        public String NAME;
        public String DESCRIPTION;
        public String CONSTRAINTS;
        public static AdvertisementAreaData instance;

        static this()
        {
            AdvertisementAreaData.instance = new AdvertisementAreaData();
        }

        public void jfields_AdvertisementAreaData()
        {
            this.NAME = "ADVERTISEMENT_NAME";
            this.DESCRIPTION = "ADVERTISEMENT_DESCRIPTION";
            this.CONSTRAINTS = "ADVERTISEMENT_CONSTRAINTS";
        }
    

        public static AdvertisementAreaData getInstance()
        {
        return AdvertisementAreaData.instance;
        }
    

        public this()
        {
            this.jfields_AdvertisementAreaData();
        }
    }
}

