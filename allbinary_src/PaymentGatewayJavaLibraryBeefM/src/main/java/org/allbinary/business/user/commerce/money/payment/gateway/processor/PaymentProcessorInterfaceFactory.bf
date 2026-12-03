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

    public class PaymentProcessorInterfaceFactory
    {
        public LogUtil logUtil;
        public static PaymentProcessorInterfaceFactory instance;

        static this()
        {
            PaymentProcessorInterfaceFactory.instance = new PaymentProcessorInterfaceFactory();
        }

        public void jfields_PaymentProcessorInterfaceFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static PaymentProcessorInterfaceFactory getInstance()
        {
        return PaymentProcessorInterfaceFactory.instance;
        }
    

        public this()
        {
            this.jfields_PaymentProcessorInterfaceFactory();
        }
    

        public virtual PaymentProcessorInterface getInstance(TransformInfoInterface transformInfoInterface)
        {
        {
            PaymentTransactionInterface paymentTransactionInterface = PaymentTransactionInterfaceRequestFactory.getInstance().getInstance(transformInfoInterface);
            String gatewayName = paymentTransactionInterface.getOrderHistory().getPaymentMethod();
            if (!(StringValidationUtil.getInstance().isEmpty(gatewayName)))
            {
                PaymentType paymentType = PaymentTypeUtil.getInstance().get(gatewayName);
                PaymentProcessorInterfaceFactoryInterface paymentProcessorInterfaceFactoryInterface = paymentType.getPaymentProcessorInterfaceFactoryInterface();
                return ((PaymentProcessorInterface)(Object)(paymentProcessorInterfaceFactoryInterface.getInstance(transformInfoInterface, paymentTransactionInterface)));
            }
            { JR.Throw(new JException("Error Getting PaymentProcessorInterface")); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENTERROR))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            { JR.Throw(e); return default; }
        }
        }
    }
}

