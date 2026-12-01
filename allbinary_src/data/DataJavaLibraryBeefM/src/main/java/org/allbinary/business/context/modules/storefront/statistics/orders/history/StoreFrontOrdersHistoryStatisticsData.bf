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

    public class StoreFrontOrdersHistoryStatisticsData
    {
        public String NAME;
        public String NUMBEROFORDERS;
        public String SUBTOTAL;
        public String SHIPPINGCOST;
        public String TAXES;
        public String TOTAL;
        public static StoreFrontOrdersHistoryStatisticsData instance;

        static this()
        {
            StoreFrontOrdersHistoryStatisticsData.instance = new StoreFrontOrdersHistoryStatisticsData();
        }

        public void jfields_StoreFrontOrdersHistoryStatisticsData()
        {
            this.NAME = "STOREFRONT_ORDERS_HISTORY_STATISTICS_NAME";
            this.NUMBEROFORDERS = "STOREFRONT_ORDERS_HISTORY_STATISTICS_NUMBER_OF_ORDERS";
            this.SUBTOTAL = "STOREFRONT_ORDERS_HISTORY_STATISTICS_SUBTOTAL";
            this.SHIPPINGCOST = "STOREFRONT_ORDERS_HISTORY_STATISTICS_SHIPPINGCOST";
            this.TAXES = "STOREFRONT_ORDERS_HISTORY_STATISTICS_TAXES";
            this.TOTAL = "STOREFRONT_ORDERS_HISTORY_STATISTICS_TOTAL";
        }
    

        public static StoreFrontOrdersHistoryStatisticsData getInstance()
        {
        return StoreFrontOrdersHistoryStatisticsData.instance;
        }
    

        public this()
        {
            this.jfields_StoreFrontOrdersHistoryStatisticsData();
        }
    }
}

