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

    public class ConsolidatedMotionRectanglesResultsCacheSingleton
    {
        public LogUtil logUtil;
        public static CacheInterface cacheInterface;

        static this()
        {
            ConsolidatedMotionRectanglesResultsCacheSingleton.cacheInterface = null;
            {
        LogUtil logUtil = LogUtil.getInstance();
        CommonStrings commonStrings = CommonStrings.getInstance();
        String STATIC_BLOCK = "Static Block";
        String instance = "MotionRectanglesResultsCacheSingleton";
        {
            logUtil.putF(commonStrings.START, instance, STATIC_BLOCK);
            ConsolidatedMotionRectanglesResultsCacheSingleton.cacheInterface = CacheInterfaceFactory.getInstance(CacheTypeFactory.getInstance().CACHE, CachePolicyFactory.getInstance().ONE_MINUTE_FIVE_MAX);
            logUtil.putF(commonStrings.END, instance, STATIC_BLOCK);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            logUtil.put(commonStrings.EXCEPTION, instance, STATIC_BLOCK, e);
        }
            }
        }

        public void jfields_ConsolidatedMotionRectanglesResultsCacheSingleton()
        {
            this.logUtil = LogUtil.getInstance();
        }
    
    

        public this()
        {
            this.jfields_ConsolidatedMotionRectanglesResultsCacheSingleton();
        }
    

        public static CacheInterface getInstance()
        {
        return ConsolidatedMotionRectanglesResultsCacheSingleton.cacheInterface;
        }
    }
}

