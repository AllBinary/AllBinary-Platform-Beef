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

    public class BillingAddressesEntityFactory
    {
        public LogUtil logUtil;
        public static BillingAddressesEntityFactory instance;

        static this()
        {
            BillingAddressesEntityFactory.instance = new BillingAddressesEntityFactory();
        }

        public void jfields_BillingAddressesEntityFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static BillingAddressesEntityFactory getInstance()
        {
        return BillingAddressesEntityFactory.instance;
        }
    

        public this()
        {
            this.jfields_BillingAddressesEntityFactory();
        }
    

        public virtual StreetAddressesEntity getInstance(String userName)
        {
        {
            return new BillingAddressesEntity(userName);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            return null;
        }
        }
    }
}

