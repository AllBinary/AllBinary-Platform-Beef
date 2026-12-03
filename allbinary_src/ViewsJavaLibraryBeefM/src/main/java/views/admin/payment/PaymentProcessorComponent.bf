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

    public class PaymentProcessorComponent : HttpStoreComponentView
    {
        public LogUtil logUtil;

        public void jfields_PaymentProcessorComponent()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_PaymentProcessorComponent();
        
        }
    

        public virtual void addDomNodeInterfaces()
        {
        PaymentProcessorInterface paymentProcessorInterface = PaymentProcessorInterfaceFactory.getInstance().getInstance(this.getTransformInfoInterface());
        paymentProcessorInterface.process();
        TransformInfoHttpInterface httpTransformInfoInterface = ((TransformInfoHttpInterface)(Object)(this.getTransformInfoInterface()));
        httpTransformInfoInterface.getWeblisketSession().removeBasket();
        this.addDomNodeInterface(((DomNodeInterface)(Object)(paymentProcessorInterface)));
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
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    }
}

