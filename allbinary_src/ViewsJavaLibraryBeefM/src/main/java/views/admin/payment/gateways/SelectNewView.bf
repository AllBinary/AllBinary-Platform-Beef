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

    public class SelectNewView : PaymentGatewayViewAbstract
    {
        public LogUtil logUtil;

        public void jfields_SelectNewView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_SelectNewView();
        
        }
    

        public virtual String view()
        {
        {
            PaymentGatewayEntityInterface paymentGatewayEntityInterface = PaymentGatewayEntityFactory.getInstance();
            BasicArrayList existingGateways = paymentGatewayEntityInterface.findPaymentTypeVectorByStore(this.getPaymentGatewayPrimaryKey().getStoreName());
            BasicArrayList allGatewaysLessExisting = BasicPaymentTypeUtil.getInstance().difference(existingGateways);
            return new PaymentGatewaysView(this.getTransformInfoInterface(), allGatewaysLessExisting).view();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "view", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    }
}

