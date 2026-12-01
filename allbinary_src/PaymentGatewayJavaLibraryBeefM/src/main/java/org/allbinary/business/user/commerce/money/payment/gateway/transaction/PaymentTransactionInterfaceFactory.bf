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

    public class PaymentTransactionInterfaceFactory
    {
        public LogUtil logUtil;
        public static PaymentTransactionInterfaceFactory instance;

        static this()
        {
            PaymentTransactionInterfaceFactory.instance = new PaymentTransactionInterfaceFactory();
        }

        public void jfields_PaymentTransactionInterfaceFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static PaymentTransactionInterfaceFactory getInstance()
        {
        return PaymentTransactionInterfaceFactory.instance;
        }
    

        public this()
        {
            this.jfields_PaymentTransactionInterfaceFactory();
        }
    

        public virtual PaymentTransactionInterface getInstance(OrderHistory orderReview)
        {
        {
            String gatewayName = orderReview.getPaymentMethod();
            if (gatewayName != null)
            {
                PaymentType paymentType = PaymentTypeUtil.getInstance().get(gatewayName);
                PaymentTransactionInterfaceFactoryInterface paymentTransactionInterfaceFactoryInterface = paymentType.getPaymentTransactionInterfaceFactoryInterface();
                PaymentTransactionInterface paymentTransactionInterface = paymentTransactionInterfaceFactoryInterface.getInstance(orderReview);
                return paymentTransactionInterface;
            }
            { JR.Throw(new JException(JR.cat(JR.cat("Failed to create PaymentTransactionInterface: ", "GatewayName is: "), JR.str(gatewayName)))); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENTERROR))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put("Failed to generate test data", this, commonStrings.GET_INSTANCE, e);
            }
            { JR.Throw(e); return default; }
        }
        }
    }
}

