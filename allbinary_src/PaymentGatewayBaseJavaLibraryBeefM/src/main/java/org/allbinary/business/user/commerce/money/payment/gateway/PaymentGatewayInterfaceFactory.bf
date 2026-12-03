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

    public class PaymentGatewayInterfaceFactory : PaymentGatewayInterfaceFactoryInterface
    {
        public LogUtil logUtil;

        public void jfields_PaymentGatewayInterfaceFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_PaymentGatewayInterfaceFactory();
        }
    

        public virtual PaymentGatewayInterface getInstance(HttpServletRequest httpServletRequest)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENT))
            {
                this.logUtil.putF("Getting", this, commonStrings.GET_INSTANCE);
            }
            return this.getInstance(new RequestParams(httpServletRequest).toHashMap());
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENTERROR))
            {
                this.logUtil.put(commonStrings.EXCEPTION, this, "getInstance(HttpServletRequest)", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    

        public virtual PaymentGatewayInterface getInstance(BasicPaymentType paymentType)
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.put(JR.toString(PaymentGatewayData.NAME), paymentType.getName());
        return this.getInstance(hashMap);
        }
    

        public virtual PaymentGatewayInterface getInstance(HashMap hashMap)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        {
            String gatewayName = ((String)(Object)(hashMap.get(JR.toString(PaymentGatewayData.NAME))));
            BasicPaymentType paymentType = BasicPaymentTypeUtil.getInstance().get(gatewayName);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENT))
            {
                this.logUtil.putF(JR.cat(JR.cat(JR.cat("Getting PaymentGatewayInterface for PaymentType: ", JR.str(paymentType.getName())), " with: "), JR.str(hashMap)), this, commonStrings.GET_INSTANCE);
            }
            PaymentGatewayInterfaceFactoryInterface paymentGatewayInterfaceFactoryInterface = paymentType.getPaymentGatewayInterfaceFactoryInterface();
            return paymentGatewayInterfaceFactoryInterface.getInstance(hashMap);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENTERROR))
            {
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            { JR.Throw(e); return default; }
        }
        }
    }
}

