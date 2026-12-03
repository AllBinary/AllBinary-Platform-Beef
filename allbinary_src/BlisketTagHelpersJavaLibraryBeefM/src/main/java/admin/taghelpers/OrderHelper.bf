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

    public class OrderHelper : TagHelper
    {
        public LogUtil logUtil;
        public WeblisketSession weblisketSession;
        public StoreFrontInterface storeFrontInterface;
        public HashMap propertiesHashMap;
        public PageContext pageContext;
        public HttpServletRequest request;

        public void jfields_OrderHelper()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(HashMap propertiesHashMap, PageContext pageContext)
        {
            this.jfields_OrderHelper();
        this.propertiesHashMap = propertiesHashMap;
        this.pageContext = pageContext;
        this.request = ((HttpServletRequest)(Object)(pageContext.getRequest()));
        String storeName = ((String)(Object)(propertiesHashMap.get(StoreFrontData.getInstance().NAME)));
        if (!(StringValidationUtil.getInstance().isEmpty(storeName)))
        {
            this.storeFrontInterface = StoreFrontFactory.getInstance(storeName);
        }
        this.weblisketSession = new WeblisketSession(this.propertiesHashMap, this.pageContext);
        }
    

        public virtual Object setPaymentGateway()
        {
        {
            Object paymentGatewayBoolean = false;
            OrderInterface orderInterface = this.weblisketSession.getOrder();
            String requestPaymentGateway = ((String)(Object)(this.request.getParameter(JR.toString(PaymentGatewayData.NAME))));
            if (!(StringValidationUtil.getInstance().isEmpty(requestPaymentGateway)))
            {
                this.weblisketSession.setPaymentMethod(requestPaymentGateway);
                orderInterface.setPaymentMethod(requestPaymentGateway);
                paymentGatewayBoolean = true;
            }
            PaymentGatewayEntity paymentGatewayEntityInterface = ((PaymentGatewayEntity)(Object)(PaymentGatewayEntityFactory.getInstance()));
            BasicArrayList paymentTypeVector = paymentGatewayEntityInterface.findPaymentTypeVectorByStore(this.weblisketSession.getStoreName());
            if (paymentTypeVector.size() == 1)
            {
                BasicPaymentType paymentType = ((BasicPaymentType)(Object)(paymentTypeVector.get(0)));
                PaymentGatewayInterface paymentGatewayInterface = ((PaymentGatewayInterface)(Object)(paymentGatewayEntityInterface.getPaymentGatewayInterface(this.weblisketSession.getStoreName(), paymentType)));
                String paymentGateway = paymentGatewayInterface.getName();
                this.weblisketSession.setPaymentMethod(paymentGateway);
                orderInterface.setPaymentMethod(paymentGateway);
                paymentGatewayBoolean = true;
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Successfully set PaymentGateway Order: ");
                stringBuffer.append_(orderInterface.getId());
                stringBuffer.append_(" to: ");
                stringBuffer.append_(orderInterface.getPaymentMethod());
                this.logUtil.putF(JR.toString(stringBuffer), this, "setPaymentGateway()");
            }
            return paymentGatewayBoolean;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Failed to set PaymentGateway for Order: ");
                {
                    OrderInterface orderInterface = this.weblisketSession.getOrder();
                    if (orderInterface != null)
                    {
                        stringBuffer.append_(orderInterface.getId());
                        stringBuffer.append_(" to: ");
                        stringBuffer.append_(orderInterface.getPaymentMethod());
                    }
                }
                if (JR.jcatching)
                {
                    JException ex = (JException)(JR.jcaught);
                    stringBuffer.append_(" Exception Getting");
                }
                this.logUtil.put(JR.toString(stringBuffer), this, "setPaymentGateway()", e);
            }
            return false;
        }
        }
    

        public virtual String process()
        {
        {
            OrderInterface order = this.weblisketSession.getOrder();
            order.setStoreName(this.storeFrontInterface.getName());
            String result = OrderProcessorUtil.getInstance().process(this.weblisketSession.getUserName(), ((Order)(Object)(order)));
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(JR.cat("Successfully Processed Order: ", JR.str(result)), this, "processOrder()");
            }
            return result;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("Failed to Process Order: ");
            {
                stringBuffer.append_(this.weblisketSession.getOrder().getId());
            }
            if (JR.jcatching)
            {
                JException ex = (JException)(JR.jcaught);
                stringBuffer.append_(" Exception Getting Id");
            }
            String error = JR.toString(stringBuffer);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
            }
            return error;
        }
        }
    }
}

