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

    public class GatewayView : PaymentGatewayViewAbstract
    {
        public LogUtil logUtil;

        public void jfields_GatewayView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_GatewayView();
        
        }
    

        public override void getFormData(HttpServletRequest request)
        {
        base.getFormData(request);
        if (StringValidationUtil.getInstance().isEmpty(this.getPaymentGatewayPrimaryKey().getName()))
        {
            this.getPaymentGatewayPrimaryKey().setName(this.getWeblisketSession().getPaymentMethod());
        }
        }
    

        public virtual String view()
        {
        {
            PaymentGatewayInterface paymentGatewayInterface = PaymentGatewayEntityFactory.getInstance().getPaymentGatewayInterface(this.getPaymentGatewayPrimaryKey().getStoreName(), BasicPaymentTypeUtil.getInstance().get(this.getPaymentGatewayPrimaryKey().getName()));
            return new PaymentGatewayComponent(this.getTransformInfoInterface(), paymentGatewayInterface).view();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "edit()", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    }
}

