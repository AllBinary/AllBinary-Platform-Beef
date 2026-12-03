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

    public class StoreFrontViewFactory
    {
        public LogUtil logUtil;

        public void jfields_StoreFrontViewFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_StoreFrontViewFactory();
        }
    

        public static DomNodeInterface getInstance(String storeName)
        {
        LogUtil logUtil = LogUtil.getInstance();
        {
            StoreFrontsEntity storeFronts = StoreFrontsEntityFactory.getInstance().getStoreFrontsEntityInstance();
            return ((DomNodeInterface)(Object)(new StoreFrontView(storeFronts.getStoreFrontInterface(storeName))));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().FACTORYERROR))
            {
                logUtil.put(commonStrings.EXCEPTION, "StoreFrontFactory", commonStrings.GET_INSTANCE, e);
            }
            return null;
        }
        }
    }
}

