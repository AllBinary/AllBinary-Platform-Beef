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

    public class StoreFrontsData
    {
        public String TYPE;
        public String RETAIL;
        public String SUBSCRIPTION;
        public String AUCTION;
        public String NEWS;
        public String BLOG;
        public String FORUM;
        public static StoreFrontsData instance;

        static this()
        {
            StoreFrontsData.instance = new StoreFrontsData();
        }

        public this()
        {
            this.jfields_StoreFrontsData();
        }

        public void jfields_StoreFrontsData()
        {
            this.TYPE = "STOREFRONTS_TYPE";
            this.RETAIL = "STOREFRONTS_RETAIL";
            this.SUBSCRIPTION = "STOREFRONTS_SUBSCRIPTION";
            this.AUCTION = "STOREFRONTS_AUCTION";
            this.NEWS = "STOREFRONTS_NEWS";
            this.BLOG = "STOREFRONTS_BLOG";
            this.FORUM = "STOREFRONTS_FORUM";
        }
    

        public static StoreFrontsData getInstance()
        {
        return StoreFrontsData.instance;
        }
    }
}

