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

    public class StoreFrontUsersStatisticsData
    {
        public String NAME;
        public String NUMBEROFUSERS;
        public static StoreFrontUsersStatisticsData instance;

        static this()
        {
            StoreFrontUsersStatisticsData.instance = new StoreFrontUsersStatisticsData();
        }

        public void jfields_StoreFrontUsersStatisticsData()
        {
            this.NAME = "STOREFRONT_USERS_STATISTICS_NAME";
            this.NUMBEROFUSERS = "STOREFRONT_USERS_STATISTICS_NUMBER_OF_USERS";
        }
    

        public this()
        {
            this.jfields_StoreFrontUsersStatisticsData();
        }
    

        public static StoreFrontUsersStatisticsData getInstance()
        {
        return StoreFrontUsersStatisticsData.instance;
        }
    }
}

