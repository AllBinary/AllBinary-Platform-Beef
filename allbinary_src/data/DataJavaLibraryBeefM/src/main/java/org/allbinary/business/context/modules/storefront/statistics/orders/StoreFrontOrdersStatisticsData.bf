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

    public class StoreFrontOrdersStatisticsData
    {
        public String NAME;
        public static StoreFrontOrdersStatisticsData instance;

        static this()
        {
            StoreFrontOrdersStatisticsData.instance = new StoreFrontOrdersStatisticsData();
        }

        public void jfields_StoreFrontOrdersStatisticsData()
        {
            this.NAME = "STOREFRONT_ORDERS_STATISTICS_NAME";
        }
    

        public static StoreFrontOrdersStatisticsData getInstance()
        {
        return StoreFrontOrdersStatisticsData.instance;
        }
    

        public this()
        {
            this.jfields_StoreFrontOrdersStatisticsData();
        }
    }
}

