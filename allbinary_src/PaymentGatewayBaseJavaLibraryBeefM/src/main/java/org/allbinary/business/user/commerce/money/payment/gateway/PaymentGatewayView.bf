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

    public class PaymentGatewayView : DomNodeInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public PaymentGatewayInterface paymentGatewayInterface;

        public void jfields_PaymentGatewayView()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(PaymentGatewayInterface paymentGatewayInterface)
        {
            this.jfields_PaymentGatewayView();
        this.paymentGatewayInterface = paymentGatewayInterface;
        }
    

        public virtual PaymentGatewayInterface getPaymentGatewayInterface()
        {
        return this.paymentGatewayInterface;
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        return hashMap;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(this.commonStrings.START, this, "toXmlNode");
            }
            HashMap hashMap = new PaymentGatewayMapping(this.paymentGatewayInterface).toHashMap();
            hashMap.putAll(this.toHashMap());
            Node paymentGatewayNode = ModDomHelper.createNodeWithValueNodes(document, JR.toString(PaymentGatewayData.NAME), hashMap);
            return paymentGatewayNode;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XSLLOGGINGERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "toXmlNode", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    }
}

