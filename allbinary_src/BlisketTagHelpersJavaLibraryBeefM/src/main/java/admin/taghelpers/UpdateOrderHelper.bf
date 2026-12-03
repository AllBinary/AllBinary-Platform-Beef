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

    public class UpdateOrderHelper : TagHelper
    {
        public LogUtil logUtil;
        public HttpServletRequest request;
        public String entryId;
        public String orderId;
        public String userName;
        public String storeName;
        public String shipDate;
        public String orderDate;
        public String transDate;
        public String cancelDate;
        public String status;
        public String paymentMethod;
        public String name;
        public String type;
        public String expiration;
        public String number;
        public String encryption;
        public String billingName;
        public String billingStreet;
        public String billingCity;
        public String billingState;
        public String billingCode;
        public String billingCountry;
        public String shippingName;
        public String shippingStreet;
        public String shippingCity;
        public String shippingState;
        public String shippingCode;
        public String shippingCountry;
        public String shippingMethodName;
        public String subTotal;
        public String shippingCost;
        public String tax;
        public String total;
        public String special;
        public String userComment;
        public String userCancelComment;
        public String storeComment;
        public String storeCancelComment;

        public void jfields_UpdateOrderHelper()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(HashMap hashMap, PageContext pageContext)
        {
            this.jfields_UpdateOrderHelper();
        this.request = ((HttpServletRequest)(Object)(pageContext.getRequest()));
        this.getFormData();
        }
    

        public void getFormData()
        {
        this.entryId = this.request.getParameter(EntryData.getInstance().ID);
        this.orderId = this.request.getParameter(OrderData.ID);
        this.userName = this.request.getParameter(UserData.USERNAME);
        this.storeName = this.request.getParameter(StoreFrontData.getInstance().NAME);
        this.shipDate = this.request.getParameter(OrderHistoryData.SHIPPEDDATE);
        this.orderDate = this.request.getParameter(OrderHistoryData.ORDERDATE);
        this.transDate = this.request.getParameter(OrderHistoryData.TRANSDATE);
        this.cancelDate = this.request.getParameter(OrderHistoryData.CANCELDATE);
        this.status = this.request.getParameter(OrderHistoryData.STATUS);
        this.paymentMethod = this.request.getParameter(PaymentData.METHOD);
        this.name = this.request.getParameter(PaymentData.NAME);
        this.type = this.request.getParameter(PaymentData.TYPE);
        this.expiration = this.request.getParameter(PaymentData.EXPIRATION);
        this.number = this.request.getParameter(PaymentData.NUMBER);
        this.encryption = this.request.getParameter(EntryData.getInstance().ENCRYPTION);
        this.billingName = this.request.getParameter(BillingAddressData.NAME);
        this.billingStreet = this.request.getParameter(BillingAddressData.STREET);
        this.billingCity = this.request.getParameter(BillingAddressData.CITY);
        this.billingState = this.request.getParameter(BillingAddressData.STATE);
        this.billingCode = this.request.getParameter(BillingAddressData.CODE);
        this.billingCountry = this.request.getParameter(BillingAddressData.COUNTRY);
        this.shippingName = this.request.getParameter(ShippingAddressData.NAME);
        this.shippingStreet = this.request.getParameter(ShippingAddressData.STREET);
        this.shippingCity = this.request.getParameter(ShippingAddressData.CITY);
        this.shippingState = this.request.getParameter(ShippingAddressData.STATE);
        this.shippingCode = this.request.getParameter(ShippingAddressData.CODE);
        this.shippingCountry = this.request.getParameter(ShippingAddressData.COUNTRY);
        this.shippingMethodName = this.request.getParameter(ShippingMethodData.NAME);
        this.subTotal = this.request.getParameter(OrderHistoryData.SUBTOTAL);
        this.shippingCost = this.request.getParameter(OrderHistoryData.SHIPPINGCOST);
        this.tax = this.request.getParameter(OrderHistoryData.TAX);
        this.total = this.request.getParameter(OrderHistoryData.TOTAL);
        this.special = this.request.getParameter(EntryData.getInstance().SPECIAL);
        this.userComment = this.request.getParameter(OrderData.CUSTOMERCOMMENT);
        this.userCancelComment = this.request.getParameter(OrderData.CUSTOMERCANCELCOMMENT);
        this.storeComment = this.request.getParameter(OrderData.STORECOMMENT);
        this.storeCancelComment = this.request.getParameter(OrderData.STORECANCELCOMMENT);
        }
    

        public virtual String update()
        {
        {
            String success = "Successful update";
            HashMap orderHashMap = StdUtil.getInstance().createHashMap();
            HashMap whereHashMap = StdUtil.getInstance().createHashMap();
            orderHashMap.put(EntryData.getInstance().ID, this.entryId);
            orderHashMap.put(OrderData.ID, this.orderId);
            orderHashMap.put(UserData.USERNAME, this.userName);
            orderHashMap.put(StoreFrontData.getInstance().NAME, this.storeName);
            orderHashMap.put(OrderHistoryData.SHIPPEDDATE, this.shipDate);
            orderHashMap.put(OrderHistoryData.ORDERDATE, this.orderDate);
            orderHashMap.put(OrderHistoryData.TRANSDATE, this.transDate);
            orderHashMap.put(OrderHistoryData.CANCELDATE, this.cancelDate);
            orderHashMap.put(OrderHistoryData.STATUS, this.status);
            orderHashMap.put(PaymentData.METHOD, this.paymentMethod);
            orderHashMap.put(PaymentData.NAME, this.name);
            orderHashMap.put(PaymentData.TYPE, this.type);
            orderHashMap.put(PaymentData.EXPIRATION, this.expiration);
            orderHashMap.put(BillingAddressData.NAME, this.billingName);
            orderHashMap.put(BillingAddressData.STREET, this.billingStreet);
            orderHashMap.put(BillingAddressData.CITY, this.billingCity);
            orderHashMap.put(BillingAddressData.STATE, this.billingState);
            orderHashMap.put(BillingAddressData.CODE, this.billingCode);
            orderHashMap.put(BillingAddressData.COUNTRY, this.billingCountry);
            orderHashMap.put(ShippingAddressData.NAME, this.shippingName);
            orderHashMap.put(ShippingAddressData.STREET, this.shippingStreet);
            orderHashMap.put(ShippingAddressData.CITY, this.shippingCity);
            orderHashMap.put(ShippingAddressData.STATE, this.shippingState);
            orderHashMap.put(ShippingAddressData.CODE, this.shippingCode);
            orderHashMap.put(ShippingAddressData.COUNTRY, this.shippingCountry);
            orderHashMap.put(ShippingMethodData.NAME, this.shippingMethodName);
            orderHashMap.put(OrderHistoryData.SUBTOTAL, this.subTotal);
            orderHashMap.put(OrderHistoryData.SHIPPINGCOST, this.shippingCost);
            orderHashMap.put(OrderHistoryData.TAX, this.tax);
            orderHashMap.put(OrderHistoryData.TOTAL, this.total);
            orderHashMap.put(EntryData.getInstance().SPECIAL, this.special);
            orderHashMap.put(OrderData.CUSTOMERCOMMENT, this.userComment);
            orderHashMap.put(OrderData.CUSTOMERCANCELCOMMENT, this.userCancelComment);
            orderHashMap.put(OrderData.STORECOMMENT, this.storeComment);
            orderHashMap.put(OrderData.STORECANCELCOMMENT, this.storeCancelComment);
            whereHashMap.put(OrderData.ID, this.orderId);
            OrderHistoryEntityFactory.getInstance().update(whereHashMap, orderHashMap);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "update()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to update order table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e);
            }
            return error;
        }
        }
    }
}

