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

    public class PaymentGatewayViewAbstract : TransformInfoHttpComposite
    {
        public PaymentGatewayPrimaryKey paymentGatewayPrimaryKey;
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
        
        this.getFormData(((HttpServletRequest)(Object)(this.getPageContext().getRequest())));
        }
    

        public virtual void getFormData(HttpServletRequest request)
        {
        String storeName = this.getWeblisketSession().getStoreName();
        String gatewayName = request.getParameter(JR.toString(PaymentGatewayData.NAME));
        this.setPaymentGatewayPrimaryKey(new PaymentGatewayPrimaryKey(storeName, gatewayName));
        }
    

        public virtual PaymentGatewayPrimaryKey getPaymentGatewayPrimaryKey()
        {
        return this.paymentGatewayPrimaryKey;
        }
    

        public virtual void setPaymentGatewayPrimaryKey(PaymentGatewayPrimaryKey paymentGatewayPrimaryKey)
        {
        this.paymentGatewayPrimaryKey = paymentGatewayPrimaryKey;
        }
    }
}

