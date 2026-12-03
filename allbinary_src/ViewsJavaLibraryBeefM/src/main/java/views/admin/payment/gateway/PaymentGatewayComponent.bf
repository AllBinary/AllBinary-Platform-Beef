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

    public class PaymentGatewayComponent : HttpStoreComponentView
    {
        public LogUtil logUtil;
        public PaymentGatewayInterface paymentGatewayInterface;

        public void jfields_PaymentGatewayComponent()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface, PaymentGatewayInterface paymentGatewayInterface) : base(transformInfoInterface)
        {
            this.jfields_PaymentGatewayComponent();
        
        this.paymentGatewayInterface = paymentGatewayInterface;
        }
    

        public virtual void addDomNodeInterfaces()
        {
        BasicPaymentType paymentType = BasicPaymentTypeUtil.getInstance().get(this.paymentGatewayInterface.getName());
        PaymentGatewayDomNodeFactoryInterface paymentGatewayDomNodeFactoryInterface = paymentType.getPaymentGatewayDomNodeFactoryInterface();
        DomNodeInterface domNodeInterface = ((DomNodeInterface)(Object)(paymentGatewayDomNodeFactoryInterface.getInstance(this.paymentGatewayInterface)));
        this.addDomNodeInterface(domNodeInterface);
        }
    

        public override String view()
        {
        {
            this.addDomNodeInterfaces();
            return base.view();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to view payment gateway";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            return error;
        }
        }
    }
}

