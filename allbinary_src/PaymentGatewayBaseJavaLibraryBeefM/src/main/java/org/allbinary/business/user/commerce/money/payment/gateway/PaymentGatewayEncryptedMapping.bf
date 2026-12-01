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

    public class PaymentGatewayEncryptedMapping : TableMappingInterface
    {
        public PaymentGatewayInterface paymentGatewayInterface;
    

        public this(PaymentGatewayInterface paymentGatewayInterface)
        {
        this.paymentGatewayInterface = paymentGatewayInterface;
        }
    

        public virtual HashMap toHashMap()
        {
        return this.paymentGatewayInterface.toHashMap(true);
        }
    

        public virtual BasicArrayList toVector()
        {
        return this.paymentGatewayInterface.toVector(true);
        }
    

        public virtual Object getKey()
        {
        return ((Object)(this.paymentGatewayInterface.getKey()));
        }
    }
}

