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

    public class PaymentType
    {
        public BasicPaymentType basicPaymentType;
        public PaymentTransactionInterfaceFactoryInterface paymentTransactionInterfaceFactoryInterface;
        public PaymentProcessorInterfaceFactoryInterface paymentProcessorInterfaceFactoryInterface;
    

        public this(BasicPaymentType basicPaymentType)
        {
        this.basicPaymentType = basicPaymentType;
        this.paymentTransactionInterfaceFactoryInterface = null;
        this.paymentProcessorInterfaceFactoryInterface = null;
        PaymentTypeUtil.getInstance().add(this);
        }
    

        public this(BasicPaymentType basicPaymentType, PaymentTransactionInterfaceFactoryInterface paymentTransactionInterfaceFactoryInterface, PaymentProcessorInterfaceFactoryInterface paymentProcessorInterfaceFactoryInterface)
        {
        this.basicPaymentType = basicPaymentType;
        this.paymentTransactionInterfaceFactoryInterface = paymentTransactionInterfaceFactoryInterface;
        this.paymentProcessorInterfaceFactoryInterface = paymentProcessorInterfaceFactoryInterface;
        PaymentTypeUtil.getInstance().add(this);
        }
    

        public virtual PaymentTransactionInterfaceFactoryInterface getPaymentTransactionInterfaceFactoryInterface()
        {
        if (this.paymentTransactionInterfaceFactoryInterface == null)
        {
            { JR.Throw(new JException("PaymentTransactionInterfaceFactoryInterface is Null")); return default; }
        }
        return this.paymentTransactionInterfaceFactoryInterface;
        }
    

        public virtual PaymentProcessorInterfaceFactoryInterface getPaymentProcessorInterfaceFactoryInterface()
        {
        if (this.paymentProcessorInterfaceFactoryInterface == null)
        {
            { JR.Throw(new JException("PaymentProcessorInterfaceFactoryInterface is Null")); return default; }
        }
        return this.paymentProcessorInterfaceFactoryInterface;
        }
    

        public virtual BasicArrayList toVector()
        {
        BasicArrayList vector = new BasicArrayListD();
        vector.addAllList(this.getBasicPaymentType().toVector());
        if (this.paymentTransactionInterfaceFactoryInterface != null)
        {
            vector.add(JR.getClass(this.paymentTransactionInterfaceFactoryInterface));
        }
        if (this.paymentProcessorInterfaceFactoryInterface != null)
        {
            vector.add(JR.getClass(this.paymentProcessorInterfaceFactoryInterface));
        }
        return vector;
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.putAll(this.getBasicPaymentType().toHashMap());
        if (this.paymentTransactionInterfaceFactoryInterface != null)
        {
            hashMap.put(JR.toString(PaymentGatewayData.PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE), JR.getClass(this.paymentTransactionInterfaceFactoryInterface));
        }
        if (this.paymentProcessorInterfaceFactoryInterface != null)
        {
            hashMap.put(JR.toString(PaymentGatewayData.PAYMENTPROCESSORINTERFACEFACTORYINTERFACE), JR.getClass(this.paymentProcessorInterfaceFactoryInterface));
        }
        return hashMap;
        }
    

        public virtual BasicPaymentType getBasicPaymentType()
        {
        return this.basicPaymentType;
        }
    }
}

