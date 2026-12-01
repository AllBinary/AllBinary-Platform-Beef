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

    public class BufferedImagePoolSingleton
    {
        public static PoolInterface poolInterface;

        static this()
        {
            BufferedImagePoolSingleton.poolInterface = null;
            {
        LogUtil logUtil = LogUtil.getInstance();
        CommonStrings commonStrings = CommonStrings.getInstance();
        String STATIC_BLOCK = "Static Block";
        String instance = "BufferedImagePoolSingleton";
        {
            logUtil.putF(commonStrings.START, instance, STATIC_BLOCK);
            BufferedImagePoolSingleton.poolInterface = PoolInterfaceFactory.getInstance(new BufferedImageCacheableFactory(), PoolTypeFactory.getInstance().VECTOR_POOL, CachePolicyFactory.getInstance().MAX_TIME_THOUSAND_MAX);
            logUtil.putF(commonStrings.END, instance, STATIC_BLOCK);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            logUtil.put(commonStrings.EXCEPTION, instance, STATIC_BLOCK, e);
        }
            }
        }
    
    

        public this()
        {
        }
    

        public static PoolInterface getInstance()
        {
        return BufferedImagePoolSingleton.poolInterface;
        }
    }
}

