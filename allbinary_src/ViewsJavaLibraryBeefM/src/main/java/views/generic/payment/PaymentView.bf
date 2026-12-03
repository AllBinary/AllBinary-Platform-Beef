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

    public class PaymentView : HttpStoreComponentView, DomNodeInterface
    {
        public LogUtil logUtil;

        public void jfields_PaymentView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_PaymentView();
        
        }
    

        public virtual Node toXmlNode(Document document)
        {
        {
            Node paymentNode = document.createElement(PaymentData.PAYMENT);
            document.appendChild(paymentNode);
            BasicArrayList paymentVector = PaymentEntityFactory.getInstance().getPaymentEntityInstance().get(this.getWeblisketSession().getUserName());
            int32 size = paymentVector.size();
            for (int32 index = 0; index < size; index++)
            {
                Payment payment = ((Payment)(Object)(paymentVector.get(index)));
                paymentNode.appendChild(payment.toXmlNode(document));
            }
            return paymentNode;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, "toXmlNode", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    

        public virtual void addDomNodeInterfaces()
        {
        this.addDomNodeInterface(((DomNodeInterface)(Object)(this)));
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
            String error = "Failed to view Payment";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            return error;
        }
        }
    }
}

