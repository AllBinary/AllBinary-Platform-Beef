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

    public class ShippingMethods : ShippingMethodsInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public BasicArrayList shippingVector;
        public ShippingInterface defaultShippingMethodInterface;

        public void jfields_ShippingMethods()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(AbeClientInformationInterface abeClientInformation, StoreFrontInterface storeFrontInterface)
        {
            this.jfields_ShippingMethods();
        this.defaultShippingMethodInterface = new ShippingMethodsFactory(abeClientInformation, storeFrontInterface).getDefaultInstance();
        this.shippingVector = new ShippingMethodsFactory(abeClientInformation, storeFrontInterface).getInstance();
        }
    

        public virtual BasicArrayList get()
        {
        return this.shippingVector;
        }
    

        public virtual ShippingInterface getShippingInterface(String name)
        {
        ShippingInterface shipping = null;
        int32 size = this.shippingVector.size();
        for (int32 index = 0; index < size; index++)
        {
            shipping = ((ShippingInterface)(Object)(this.shippingVector.get(index)));
            if (JString.compareTo(name, shipping.getName()) == 0)
            {
                return shipping;
            }
        }
        String error = JR.cat("Error Finding Shipping: ", JR.str(name));
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SHIPPINGERROR))
        {
            this.logUtil.putF(this.commonStrings.EXCEPTION, this, "getShippingInterface(String name)");
        }
        { JR.Throw(new JException(error)); return default; }
        }
    

        public virtual ShippingInterface getDefault()
        {
        return this.defaultShippingMethodInterface;
        }
    }
}

