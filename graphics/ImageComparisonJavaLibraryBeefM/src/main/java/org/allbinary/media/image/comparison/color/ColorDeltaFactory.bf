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

    public class ColorDeltaFactory
    {
        public LogUtil logUtil;
        public static AutomaticCacheInterface cacheInterface;

        static this()
        {
            ColorDeltaFactory.cacheInterface = null;
            {
        LogUtil logUtil = LogUtil.getInstance();
        CommonStrings commonStrings = CommonStrings.getInstance();
        String STATIC_BLOCK = "Static Block";
        String instance = "ColorDeltaFactory";
        {
            logUtil.putF(commonStrings.START, instance, STATIC_BLOCK);
            ColorDeltaFactory.cacheInterface = ((AutomaticCacheInterface)(Object)(CacheInterfaceFactory.getInstance(CacheTypeFactory.getInstance().CACHE, CachePolicyFactory.getInstance().THIRTY_MINUTES_TEN_THOUSAND_MAX)));
            logUtil.putF(commonStrings.END, instance, STATIC_BLOCK);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            logUtil.put(commonStrings.EXCEPTION, instance, STATIC_BLOCK, e);
        }
            }
        }

        public void jfields_ColorDeltaFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    
    

        public this()
        {
            this.jfields_ColorDeltaFactory();
        }
    

        public static ColorDelta getInstance(int32 rgb1, int32 rgb2)
        {
        ColorDelta colorDelta = ((ColorDelta)(Object)(ColorDeltaFactory.cacheInterface.get(ColorDelta.getKey(rgb1, rgb2))));
        if (colorDelta == null)
        {
            colorDelta = new ColorDelta(rgb1, rgb2);
        }
        return colorDelta;
        }
    }
}

