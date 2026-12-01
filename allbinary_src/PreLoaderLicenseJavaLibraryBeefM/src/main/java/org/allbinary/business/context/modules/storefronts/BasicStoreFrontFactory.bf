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

    public class BasicStoreFrontFactory
    {
        public LogUtil logUtil;
        public static BasicStoreFrontFactory instance;

        static this()
        {
            BasicStoreFrontFactory.instance = new BasicStoreFrontFactory();
        }

        public void jfields_BasicStoreFrontFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static BasicStoreFrontFactory getInstance()
        {
        return BasicStoreFrontFactory.instance;
        }
    

        public this()
        {
            this.jfields_BasicStoreFrontFactory();
        }
    

        public virtual BasicStoreFrontInterface getInstance(String storeName)
        {
        {
            BasicStoreFrontsEntity storeFronts = new BasicStoreFrontsEntity();
            return storeFronts.getStoreFrontInterface(storeName);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().FACTORYERROR))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            return null;
        }
        }
    }
}

