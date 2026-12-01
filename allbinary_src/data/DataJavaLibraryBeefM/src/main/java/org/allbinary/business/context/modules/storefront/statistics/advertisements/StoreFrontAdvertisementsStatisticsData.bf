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

    public class StoreFrontAdvertisementsStatisticsData
    {
        public String NAME;
        public static StoreFrontAdvertisementsStatisticsData instance;

        static this()
        {
            StoreFrontAdvertisementsStatisticsData.instance = new StoreFrontAdvertisementsStatisticsData();
        }

        public void jfields_StoreFrontAdvertisementsStatisticsData()
        {
            this.NAME = "STOREFRONT_ADVERTISEMENTS_STATISTICS_NAME";
        }
    

        public static StoreFrontAdvertisementsStatisticsData getInstance()
        {
        return StoreFrontAdvertisementsStatisticsData.instance;
        }
    

        public this()
        {
            this.jfields_StoreFrontAdvertisementsStatisticsData();
        }
    }
}

