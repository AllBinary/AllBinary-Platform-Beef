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

    public class CachePolicyFactory
    {
        public String NAME;
        public CachePolicy MAX_TIME_THOUSAND_MAX;
        public CachePolicy THIRTY_MINUTES_TEN_THOUSAND_MAX;
        public CachePolicy THIRTY_MINUTES_FIFTY_THOUSAND_MAX;
        public CachePolicy ONE_MINUTE_FIVE_MAX;
        public CachePolicy ONE_MINUTE_TEN_MAX;
        public CachePolicy ONE_MINUTE_ONE_HUNDRED_MAX;
        public static CachePolicyFactory instance;

        static this()
        {
            CachePolicyFactory.instance = new CachePolicyFactory();
        }

        public this()
        {
            this.jfields_CachePolicyFactory();
        }

        public void jfields_CachePolicyFactory()
        {
            this.NAME = "lru";
            this.MAX_TIME_THOUSAND_MAX = new CachePolicy(this.NAME, JLong.MAX_VALUE, 1000);
            this.THIRTY_MINUTES_TEN_THOUSAND_MAX = new CachePolicy(this.NAME, (1000 * 60) * 30, 10000);
            this.THIRTY_MINUTES_FIFTY_THOUSAND_MAX = new CachePolicy(this.NAME, (1000 * 60) * 30, 100000);
            this.ONE_MINUTE_FIVE_MAX = new CachePolicy(this.NAME, (1000 * 60) * 1, 5);
            this.ONE_MINUTE_TEN_MAX = new CachePolicy(this.NAME, (1000 * 60) * 1, 10);
            this.ONE_MINUTE_ONE_HUNDRED_MAX = new CachePolicy(this.NAME, (1000 * 60) * 1, 100);
        }
    

        public static CachePolicyFactory getInstance()
        {
        return CachePolicyFactory.instance;
        }
    }
}

