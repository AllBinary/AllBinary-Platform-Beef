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

    public class AdvertisementSearchData
    {
        public String TITLE;
        public String PRICE;
        public String RELEVANCY;
        public String POPULARITY;
        public static AdvertisementSearchData instance;

        static this()
        {
            AdvertisementSearchData.instance = new AdvertisementSearchData();
        }

        public void jfields_AdvertisementSearchData()
        {
            this.TITLE = "AFFILIATE_TITLE";
            this.PRICE = "AFFILIATE_PRICE";
            this.RELEVANCY = "AFFILIATE_RELEVANCY";
            this.POPULARITY = "AFFILIATE_POPULARITY";
        }
    

        public static AdvertisementSearchData getInstance()
        {
        return AdvertisementSearchData.instance;
        }
    

        public this()
        {
            this.jfields_AdvertisementSearchData();
        }
    }
}

