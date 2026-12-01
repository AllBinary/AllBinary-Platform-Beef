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

    public class PaymentGatewayPageData
    {
        public String MAKEPAYMENT;
        public String CHECKOUT;
        public String SHIPPING;
        public String SHIPPINGADDRESS;
        public String SHIPPINGADDRESSACTION;
        public String BILLINGADDRESS;
        public String PAYMENT;
        public String AUTHORIZE;
        public String FINISH;
        public const String EXTENSION = ".jsp";
        public static String NAME;
        public const String FORWARDMAKEPAYMENT = "MakePayment.jsp";
        public static String PAYMENTOPTIONS;
        public static String STARTCHECKOUT;

        static this()
        {
            PaymentGatewayPageData.NAME = StringUtil.getInstance().EMPTY_STRING;
            PaymentGatewayPageData.PAYMENTOPTIONS = JR.cat("PaymentOptions", JR.str(PaymentGatewayPageData.EXTENSION));
            PaymentGatewayPageData.STARTCHECKOUT = JR.cat("StartCheckout", JR.str(PaymentGatewayPageData.EXTENSION));
        }
    

        public this(String location, String paymentMethod)
        {
        String paymentMethodString = JR.cat(JR.str(PaymentGatewayPageData.NAME), JR.str(paymentMethod));
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(location);
        stringBuffer.append_("MakePayment");
        stringBuffer.append_(PaymentGatewayPageData.EXTENSION);
        this.MAKEPAYMENT = JR.toString(stringBuffer);
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append_(paymentMethodString);
        stringBuffer.append_("Checkout");
        stringBuffer.append_(PaymentGatewayPageData.EXTENSION);
        this.CHECKOUT = JR.toString(stringBuffer);
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append_(paymentMethodString);
        stringBuffer.append_("Shipping");
        stringBuffer.append_(PaymentGatewayPageData.EXTENSION);
        this.SHIPPING = JR.toString(stringBuffer);
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append_(paymentMethodString);
        stringBuffer.append_("ShippingAddress");
        stringBuffer.append_(PaymentGatewayPageData.EXTENSION);
        this.SHIPPINGADDRESS = JR.toString(stringBuffer);
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append_(paymentMethodString);
        stringBuffer.append_("ShippingAddressAction");
        stringBuffer.append_(PaymentGatewayPageData.EXTENSION);
        this.SHIPPINGADDRESSACTION = JR.toString(stringBuffer);
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append_(paymentMethodString);
        stringBuffer.append_("BillingAddress");
        stringBuffer.append_(PaymentGatewayPageData.EXTENSION);
        this.BILLINGADDRESS = JR.toString(stringBuffer);
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append_(paymentMethodString);
        stringBuffer.append_("Payment");
        stringBuffer.append_(PaymentGatewayPageData.EXTENSION);
        this.PAYMENT = JR.toString(stringBuffer);
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append_(paymentMethodString);
        stringBuffer.append_("Authorize");
        stringBuffer.append_(PaymentGatewayPageData.EXTENSION);
        this.AUTHORIZE = JR.toString(stringBuffer);
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append_(paymentMethodString);
        stringBuffer.append_("PaymentFinish");
        stringBuffer.append_(PaymentGatewayPageData.EXTENSION);
        this.FINISH = JR.toString(stringBuffer);
        }
    }
}

