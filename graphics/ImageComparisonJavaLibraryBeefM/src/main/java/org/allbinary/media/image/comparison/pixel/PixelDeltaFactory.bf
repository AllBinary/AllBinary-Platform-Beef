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

    public class PixelDeltaFactory
    {
        public LogUtil logUtil;
        public static AutomaticCacheInterface cacheInterface;

        static this()
        {
            PixelDeltaFactory.cacheInterface = null;
            {
        LogUtil logUtil = LogUtil.getInstance();
        CommonStrings commonStrings = CommonStrings.getInstance();
        String STATIC_BLOCK = "Static Block";
        String instance = "PixelDeltaFactory";
        {
            logUtil.putF(commonStrings.START, instance, STATIC_BLOCK);
            PixelDeltaFactory.cacheInterface = ((AutomaticCacheInterface)(Object)(CacheInterfaceFactory.getInstance(CacheTypeFactory.getInstance().CACHE, CachePolicyFactory.getInstance().THIRTY_MINUTES_TEN_THOUSAND_MAX)));
            logUtil.putF(commonStrings.END, instance, STATIC_BLOCK);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            logUtil.put(commonStrings.EXCEPTION, instance, STATIC_BLOCK, e);
        }
            }
        }

        public void jfields_PixelDeltaFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    
    

        public this()
        {
            this.jfields_PixelDeltaFactory();
        }
    

        public static PixelDelta getInstance(int32 x, int32 y, int32 rgb1, int32 rgb2)
        {
        GPoint point = PointFactory.getInstance().createXY(x, y);
        ColorDelta colorDelta = ColorDeltaFactory.getInstance(rgb1, rgb2);
        PixelDelta pixelDelta = ((PixelDelta)(Object)(PixelDeltaFactory.cacheInterface.get(PixelDelta.getKey(point, colorDelta))));
        if (pixelDelta == null)
        {
            pixelDelta = new PixelDelta(point, colorDelta);
        }
        return pixelDelta;
        }
    }
}

