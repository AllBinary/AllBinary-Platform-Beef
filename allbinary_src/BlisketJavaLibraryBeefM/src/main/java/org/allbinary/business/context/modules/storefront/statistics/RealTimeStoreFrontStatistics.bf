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

    public class RealTimeStoreFrontStatistics : StoreFrontStatisticsInterface
    {
        public StoreFrontAdvertisementsStatisticsInterface storeFrontAdvertisementsStatisticsInterface;
        public StoreFrontUsersStatisticsInterface storeFrontUsersStatisticsInterface;
        public StoreFrontInventoryStatisticsInterface storeFrontInventoryStatisticsInterface;
        public StoreFrontOrdersHistoryStatisticsInterface storeFrontOrderHistoryStatisticsInterface;
    

        public this(StoreFrontInterface storeFrontInterface)
        {
        this.storeFrontAdvertisementsStatisticsInterface = ((StoreFrontAdvertisementsStatisticsInterface)(Object)(new StoreFrontAdvertisementsStatistics(storeFrontInterface)));
        this.storeFrontUsersStatisticsInterface = ((StoreFrontUsersStatisticsInterface)(Object)(new StoreFrontUsersStatistics(storeFrontInterface)));
        this.storeFrontInventoryStatisticsInterface = ((StoreFrontInventoryStatisticsInterface)(Object)(new StoreFrontInventoryStatistics(storeFrontInterface)));
        this.storeFrontOrderHistoryStatisticsInterface = ((StoreFrontOrdersHistoryStatisticsInterface)(Object)(new StoreFrontOrdersHistoryStatistics(storeFrontInterface)));
        }
    

        public virtual StoreFrontAdvertisementsStatisticsInterface getAdvertisements()
        {
        return this.storeFrontAdvertisementsStatisticsInterface;
        }
    

        public virtual StoreFrontUsersStatisticsInterface getUsers()
        {
        return this.storeFrontUsersStatisticsInterface;
        }
    

        public virtual StoreFrontInventoryStatisticsInterface getInventory()
        {
        return this.storeFrontInventoryStatisticsInterface;
        }
    

        public virtual StoreFrontOrdersHistoryStatisticsInterface getOrders()
        {
        return this.storeFrontOrderHistoryStatisticsInterface;
        }
    }
}

