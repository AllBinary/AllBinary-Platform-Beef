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

    public class ColorCacheFactory
    {
        public static AutomaticCacheInterface cacheInterface;

        static this()
        {
            ColorCacheFactory.cacheInterface = null;
            {
        LogUtil logUtil = LogUtil.getInstance();
        CommonStrings commonStrings = CommonStrings.getInstance();
        String STATIC_BLOCK = "Static Block";
        {
            logUtil.putF(commonStrings.START, "ColorCacheFactory", STATIC_BLOCK);
            ColorCacheFactory.cacheInterface = AutomaticCacheInterfaceFactory.getInstance(new ColorCacheableFactory(), CacheTypeFactory.getInstance().CACHE, CachePolicyFactory.getInstance().THIRTY_MINUTES_TEN_THOUSAND_MAX);
            logUtil.putF(commonStrings.END, "ColorCacheFactory", STATIC_BLOCK);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            logUtil.put(commonStrings.EXCEPTION, "ColorCacheFactory", STATIC_BLOCK, e);
        }
            }
        }
    
    

        public this()
        {
        }
    

        public static AutomaticCacheInterface getInstance()
        {
        return ColorCacheFactory.cacheInterface;
        }
    }
}

