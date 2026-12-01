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

    public class StoreFrontStatisticsData
    {
        public String NAME;
        public static StoreFrontStatisticsData instance;

        static this()
        {
            StoreFrontStatisticsData.instance = new StoreFrontStatisticsData();
        }

        public void jfields_StoreFrontStatisticsData()
        {
            this.NAME = "STOREFRONT_STATISTICS_NAME";
        }
    

        public static StoreFrontStatisticsData getInstance()
        {
        return StoreFrontStatisticsData.instance;
        }
    

        public this()
        {
            this.jfields_StoreFrontStatisticsData();
        }
    }
}

