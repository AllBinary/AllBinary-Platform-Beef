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

    public class BasicPaymentType
    {
        public String name;
        public String value;
        public PaymentGatewayInterfaceFactoryInterface paymentGatewayInterfaceFactoryInterface;
        public PaymentGatewayDomNodeFactoryInterface paymentGatewayDomNodeFactoryInterface;
    

        public this(String paymentMethod)
        {
        this.init(paymentMethod);
        }
    

        public this(String paymentMethod, PaymentGatewayInterfaceFactoryInterface paymentGatewayInterfaceFactoryInterface, PaymentGatewayDomNodeFactoryInterface paymentGatewayDomNodeFactoryInterface)
        {
        this.init(paymentMethod);
        this.paymentGatewayInterfaceFactoryInterface = paymentGatewayInterfaceFactoryInterface;
        this.paymentGatewayDomNodeFactoryInterface = paymentGatewayDomNodeFactoryInterface;
        }
    

        public void init(String paymentMethod)
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        String UNDERSCORE = "_";
        hashMap.put(CommonSeps.getInstance().SPACE, UNDERSCORE);
        hashMap.put(AbPathData.getInstance().EXTENSION_SEP, UNDERSCORE);
        hashMap.put("-", UNDERSCORE);
        Replace replace = new Replace(hashMap);
        this.name = replace.all(paymentMethod);
        this.value = paymentMethod;
        BasicPaymentTypeUtil.getInstance().add(this);
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual String getValue()
        {
        return this.value;
        }
    

        public virtual PaymentGatewayInterfaceFactoryInterface getPaymentGatewayInterfaceFactoryInterface()
        {
        if (this.paymentGatewayInterfaceFactoryInterface == null)
        {
            { JR.Throw(new JException("PaymentGatewayInterfaceFactoryInterface is Null")); return default; }
        }
        return this.paymentGatewayInterfaceFactoryInterface;
        }
    

        public virtual PaymentGatewayDomNodeFactoryInterface getPaymentGatewayDomNodeFactoryInterface()
        {
        if (this.paymentGatewayDomNodeFactoryInterface == null)
        {
            { JR.Throw(new JException("PaymentGatewayDomNodeFactoryInterface is Null")); return default; }
        }
        return this.paymentGatewayDomNodeFactoryInterface;
        }
    

        public virtual Object getKey()
        {
        return this.getName();
        }
    

        public virtual BasicArrayList toVector()
        {
        BasicArrayList vector = new BasicArrayListD();
        vector.add(this.name);
        vector.add(this.value);
        return vector;
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.put(JR.toString(PaymentGatewayData.NAME), this.name);
        hashMap.put(JR.toString(PaymentGatewayData.VALUE), this.value);
        return hashMap;
        }
    

        public override String toString()
        {
        return this.name;
        }
    }
}

