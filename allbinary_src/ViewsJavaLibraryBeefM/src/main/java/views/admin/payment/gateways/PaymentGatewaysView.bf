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

    public class PaymentGatewaysView : HttpStoreComponentView, DomNodeInterface
    {
        public LogUtil logUtil;
        public BasicArrayList paymentGatewayVector;

        public void jfields_PaymentGatewaysView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface, BasicArrayList gatewayVector) : base(transformInfoInterface)
        {
            this.jfields_PaymentGatewaysView();
        
        this.paymentGatewayVector = gatewayVector;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        {
            String storeName = this.getTransformInfoInterface().getStoreName();
            Node paymentGatewaysNode = document.createElement(PaymentGatewaysData.NAME);
            int32 size = this.paymentGatewayVector.size();
            for (int32 index = 0; index < size; index++)
            {
                BasicPaymentType paymentType = ((BasicPaymentType)(Object)(this.paymentGatewayVector.get(index)));
                HashMap hashMap = paymentType.toHashMap();
                hashMap.put(EntryData.getInstance().DEFAULT, PaymentTypeUtil.getInstance().getDefault(storeName).getBasicPaymentType().getName());
                Node paymentGatewayNode = ModDomHelper.createNodeWithValueNodes(document, JR.toString(PaymentGatewayData.NAME), hashMap);
                paymentGatewaysNode.appendChild(paymentGatewayNode);
            }
            return paymentGatewaysNode;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XSLLOGGINGERROR))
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
            String error = "Failed to view payment gateways";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            return error;
        }
        }
    }
}

