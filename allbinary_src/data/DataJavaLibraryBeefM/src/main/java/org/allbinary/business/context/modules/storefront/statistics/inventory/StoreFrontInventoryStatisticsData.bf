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

    public class StoreFrontInventoryStatisticsData
    {
        public String NAME;
        public String NUMBEROFITEMS;
        public String TOTALVALUE;
        public static StoreFrontInventoryStatisticsData instance;

        static this()
        {
            StoreFrontInventoryStatisticsData.instance = new StoreFrontInventoryStatisticsData();
        }

        public void jfields_StoreFrontInventoryStatisticsData()
        {
            this.NAME = "STOREFRONT_INVENTORY_STATISTICS_NAME";
            this.NUMBEROFITEMS = "STOREFRONT_INVENTORY_STATISTICS_NUMBER_OF_ITEMS";
            this.TOTALVALUE = "STOREFRONT_INVENTORY_STATISTICS_TOTAL_VALUE";
        }
    

        public static StoreFrontInventoryStatisticsData getInstance()
        {
        return StoreFrontInventoryStatisticsData.instance;
        }
    

        public this()
        {
            this.jfields_StoreFrontInventoryStatisticsData();
        }
    }
}

