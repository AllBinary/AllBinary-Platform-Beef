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

    public class PaymentTransactionInterfaceRequestFactory
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public static PaymentTransactionInterfaceRequestFactory instance;

        static this()
        {
            PaymentTransactionInterfaceRequestFactory.instance = new PaymentTransactionInterfaceRequestFactory();
        }

        public void jfields_PaymentTransactionInterfaceRequestFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public static PaymentTransactionInterfaceRequestFactory getInstance()
        {
        return PaymentTransactionInterfaceRequestFactory.instance;
        }
    

        public this()
        {
            this.jfields_PaymentTransactionInterfaceRequestFactory();
        }
    

        public virtual PaymentTransactionInterface getInstance(TransformInfoInterface transformInfoInterface)
        {
        {
            TransformInfoHttpInterface httpTransformInfoInterface = ((TransformInfoHttpInterface)(Object)(transformInfoInterface));
            PageContext pageContext = httpTransformInfoInterface.getPageContext();
            HttpServletRequest httpServletRequest = ((HttpServletRequest)(Object)(pageContext.getRequest()));
            String command = httpServletRequest.getParameter(GLOBALS2.ADMINCOMMAND);
            if ((command != null) && (JString.compareTo(command, GLOBALS2.AUTHORIZEFORMEVALBODYONERROR) == 0))
            {
                return this.generateFromTestData(transformInfoInterface);
            }
            else
            {
                HashMap propertiesHashMap = httpTransformInfoInterface.getPropertiesHashMap();
                WeblisketSession weblisketSession = new WeblisketSession(propertiesHashMap, pageContext);
                StoreFrontInterface storeFrontInterface = StoreFrontFactory.getInstance(weblisketSession.getStoreName());
                OrderInterface order = weblisketSession.getOrder();
                String orderId = order.getId();
                OrderHistoryEntityInterface orderHistoryEntityInterface = OrderHistoryEntityFactory.getInstance();
                OrderHistory orderReview = orderHistoryEntityInterface.getOrder(orderId);
                Payment orderPaymentInfo = orderReview.getPaymentInfo();
                orderPaymentInfo.setTransactionType(JR.toString(TransactionTypeFactory.getInstance().SALE));
                orderPaymentInfo.setTenderType(JR.toString(TenderTypeFactory.getInstance().CREDITCARD));
                orderReview.setPaymentInfo(orderPaymentInfo);
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENT))
                {
                    this.logUtil.putF(orderReview.getId(), this, "getPaymentTransactionInterface()");
                }
                PaymentTransactionInterface paymentTransactionInterface = PaymentTransactionInterfaceFactory.getInstance().getInstance(orderReview);
                return paymentTransactionInterface;
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENTERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getPaymentTransactionInterface()", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    

        public PaymentTransactionInterface generateFromTestData(TransformInfoInterface transformInfoInterface)
        {
        {
            TransformInfoHttpInterface httpTransformInfoInterface = ((TransformInfoHttpInterface)(Object)(transformInfoInterface));
            HashMap propertiesHashMap = httpTransformInfoInterface.getPropertiesHashMap();
            PageContext pageContext = httpTransformInfoInterface.getPageContext();
            WeblisketSession weblisketSession = new WeblisketSession(propertiesHashMap, pageContext);
            StoreFrontInterface storeFrontInterface = StoreFrontFactory.getInstance(weblisketSession.getStoreName());
            HttpServletRequest httpServletRequest = ((HttpServletRequest)(Object)(pageContext.getRequest()));
            String gatewayName = ((String)(Object)(weblisketSession.getPaymentMethod()));
            if (StringValidationUtil.getInstance().isEmpty(gatewayName))
            {
                gatewayName = httpServletRequest.getParameter(JR.toString(PaymentGatewayData.NAME));
            }
            String transactionType = httpServletRequest.getParameter(PaymentData.TRANSACTIONTYPE);
            String tenderType = httpServletRequest.getParameter(PaymentData.TENDERTYPE);
            Payment payment = new Payment();
            payment.setTransactionType(transactionType);
            payment.setTenderType(tenderType);
            OrderHistory orderReview = new OrderHistory(new Basket());
            orderReview.setStoreName(storeFrontInterface.getName());
            orderReview.setPaymentMethod(gatewayName);
            orderReview.setUserName("testing");
            String orderId = httpServletRequest.getParameter("orderNumber");
            if ((orderId == null) || (JString.compareTo(orderId, StringUtil.getInstance().EMPTY_STRING) == 0))
            {
                orderId = new OrderIdGenerator().getNext();
                orderReview.setId(orderId);
                String account = httpServletRequest.getParameter("account");
                String expirationDate = httpServletRequest.getParameter("expirationDate");
                String checkNumber = httpServletRequest.getParameter("checkNumber");
                String driversLicense = httpServletRequest.getParameter("driversLicense");
                String magneticInkCheckReader = httpServletRequest.getParameter("magneticInkCheckReader");
                String aba = httpServletRequest.getParameter("aba");
                String accountType = httpServletRequest.getParameter("accountType");
                String name = httpServletRequest.getParameter("name");
                payment.setName(name);
                payment.setNumber(account);
                payment.setExpiration(expirationDate);
                payment.setCheckNumber(checkNumber);
                payment.setDriversLicense(driversLicense);
                payment.setMagneticInkCheckReader(magneticInkCheckReader);
                payment.setAba(aba);
                payment.setAccountType(accountType);
                String street = httpServletRequest.getParameter("street");
                String city = httpServletRequest.getParameter("city");
                String state = httpServletRequest.getParameter("state");
                String zip = httpServletRequest.getParameter("zip");
                StreetAddress streetAddress = new StreetAddress();
                streetAddress.setName(name);
                streetAddress.setStreet(street);
                streetAddress.setCity(city);
                streetAddress.setState(state);
                streetAddress.setCode(zip);
                String email = httpServletRequest.getParameter("email");
                String amount = httpServletRequest.getParameter("amount");
                orderReview.setTotal(new Money(amount));
                orderReview.setBillingAddress(streetAddress);
            }
            else
            {
                orderReview.setId(orderId);
            }
            orderReview.setPaymentInfo(payment);
            PaymentTransactionInterface paymentTransactionInterface = PaymentTransactionInterfaceFactory.getInstance().getInstance(orderReview);
            return paymentTransactionInterface;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENTERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "generatePaymentTransactionInterfaceFromTestData()", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    }
}

