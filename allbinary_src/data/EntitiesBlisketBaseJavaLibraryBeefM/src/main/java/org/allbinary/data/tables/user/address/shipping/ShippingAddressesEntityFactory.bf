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

    public class ShippingAddressesEntityFactory
    {
        public LogUtil logUtil;
        public static ShippingAddressesEntityFactory instance;

        static this()
        {
            ShippingAddressesEntityFactory.instance = new ShippingAddressesEntityFactory();
        }

        public void jfields_ShippingAddressesEntityFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static ShippingAddressesEntityFactory getInstance()
        {
        return ShippingAddressesEntityFactory.instance;
        }
    

        public this()
        {
            this.jfields_ShippingAddressesEntityFactory();
        }
    

        public virtual StreetAddressesEntity getInstance(String userName)
        {
        {
            return new ShippingAddressesEntity(userName);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR))
            {
                this.logUtil.put(commonStrings.EXCEPTION, this, "getShippingAddressesEntityInstance()", e);
            }
            return null;
        }
        }
    }
}

