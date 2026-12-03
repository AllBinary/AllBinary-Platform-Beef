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

    public class OrderHistory : Order, OrderHistoryInterface
    {
        public String userName;
        public StreetAddress shippingAddress;
        public StreetAddress billingAddress;
        public Payment payment;
        public String shipDate;
        public String orderDate;
        public String transDate;
        public String cancelDate;
        public String status;
        public Money subTotal;
        public Money shippingCost;
        public Money taxes;
        public Money total;
    

        public this(BasketInterface basketInterface) : base(basketInterface)
        {
        
        }
    

        public this(BasketInterface basketInterface, OrderHistory orderHistory) : base(orderHistory.getStoreName(), basketInterface, orderHistory.getId(), orderHistory.getShippingMethod(), orderHistory.getSpecial(), orderHistory.getPaymentMethod())
        {
        
        this.userName = orderHistory.getUserName();
        this.shippingAddress = orderHistory.getShippingAddress();
        this.billingAddress = orderHistory.getBillingAddress();
        this.payment = orderHistory.getPaymentInfo();
        this.shipDate = orderHistory.getShipDate();
        this.orderDate = orderHistory.getOrderDate();
        this.transDate = orderHistory.getTransDate();
        this.cancelDate = orderHistory.getCancelDate();
        this.status = orderHistory.getStatus();
        this.subTotal = orderHistory.getSubTotal();
        this.shippingCost = orderHistory.getShippingCost();
        this.taxes = orderHistory.getTaxes();
        this.total = orderHistory.getTotal();
        base.setUserComments(((String)(Object)(orderHistory.getUserComments())));
        base.setUserCancelComments(((String)(Object)(orderHistory.getUserCancelComments())));
        base.setStoreComments(((String)(Object)(orderHistory.getStoreComments())));
        base.setStoreCancelComments(((String)(Object)(orderHistory.getStoreCancelComments())));
        }
    

        public this(BasketInterface basketInterface, HashMap orderHistoryHashMap) : base(((String)(Object)(orderHistoryHashMap.get(StoreFrontData.getInstance().NAME))), basketInterface, ((String)(Object)(orderHistoryHashMap.get(OrderData.ID))), ((String)(Object)(orderHistoryHashMap.get(ShippingMethodData.NAME))), ((String)(Object)(orderHistoryHashMap.get(EntryData.getInstance().SPECIAL))), ((String)(Object)(orderHistoryHashMap.get(PaymentData.METHOD))))
        {
        
        this.shippingAddress = new StreetAddress(((String)(Object)(orderHistoryHashMap.get(ShippingAddressData.NAME))), ((String)(Object)(orderHistoryHashMap.get(ShippingAddressData.STREET))), ((String)(Object)(orderHistoryHashMap.get(ShippingAddressData.CITY))), ((String)(Object)(orderHistoryHashMap.get(ShippingAddressData.STATE))), ((String)(Object)(orderHistoryHashMap.get(ShippingAddressData.CODE))), ((String)(Object)(orderHistoryHashMap.get(ShippingAddressData.COUNTRY))));
        this.billingAddress = new StreetAddress(((String)(Object)(orderHistoryHashMap.get(BillingAddressData.NAME))), ((String)(Object)(orderHistoryHashMap.get(BillingAddressData.STREET))), ((String)(Object)(orderHistoryHashMap.get(BillingAddressData.CITY))), ((String)(Object)(orderHistoryHashMap.get(BillingAddressData.STATE))), ((String)(Object)(orderHistoryHashMap.get(BillingAddressData.CODE))), ((String)(Object)(orderHistoryHashMap.get(BillingAddressData.COUNTRY))));
        this.payment = new Payment(orderHistoryHashMap);
        this.userName = ((String)(Object)(orderHistoryHashMap.get(UserData.USERNAME)));
        this.orderDate = ((String)(Object)(orderHistoryHashMap.get(OrderHistoryData.ORDERDATE)));
        this.shipDate = ((String)(Object)(orderHistoryHashMap.get(OrderHistoryData.SHIPPEDDATE)));
        this.transDate = ((String)(Object)(orderHistoryHashMap.get(OrderHistoryData.TRANSDATE)));
        this.cancelDate = ((String)(Object)(orderHistoryHashMap.get(OrderHistoryData.CANCELDATE)));
        this.status = ((String)(Object)(orderHistoryHashMap.get(OrderHistoryData.STATUS)));
        this.subTotal = new Money(((String)(Object)(orderHistoryHashMap.get(OrderHistoryData.SUBTOTAL))));
        this.total = new Money(((String)(Object)(orderHistoryHashMap.get(OrderHistoryData.TOTAL))));
        this.shippingCost = new Money(((String)(Object)(orderHistoryHashMap.get(OrderHistoryData.SHIPPINGCOST))));
        this.taxes = new Money(((String)(Object)(orderHistoryHashMap.get(OrderHistoryData.TAX))));
        base.setUserComments(((String)(Object)(orderHistoryHashMap.get(OrderData.CUSTOMERCOMMENT))));
        base.setUserCancelComments(((String)(Object)(orderHistoryHashMap.get(OrderData.CUSTOMERCANCELCOMMENT))));
        base.setStoreComments(((String)(Object)(orderHistoryHashMap.get(OrderData.STORECOMMENT))));
        base.setStoreCancelComments(((String)(Object)(orderHistoryHashMap.get(OrderData.STORECANCELCOMMENT))));
        }
    

        public virtual void setUserName(String value)
        {
        this.userName = value;
        }
    

        public virtual void setDefaultShippingAddress(StreetAddress shippingAddress)
        {
        this.shippingAddress = shippingAddress;
        }
    

        public virtual void setBillingAddress(StreetAddress billingAddress)
        {
        this.billingAddress = billingAddress;
        }
    

        public virtual void setPaymentInfo(Payment payment)
        {
        this.payment = payment;
        }
    

        public virtual void setShipDate(String value)
        {
        this.shipDate = value;
        }
    

        public virtual void setOrderDate(String value)
        {
        this.orderDate = value;
        }
    

        public virtual void setTransDate(String value)
        {
        this.transDate = value;
        }
    

        public virtual void setCancelDate(String value)
        {
        this.cancelDate = value;
        }
    

        public virtual void setStatus(String value)
        {
        this.status = value;
        }
    

        public virtual void setSubTotal(Money value)
        {
        this.subTotal = value;
        }
    

        public virtual void setShippingCost(Money value)
        {
        this.shippingCost = value;
        }
    

        public virtual void setTaxes(Money value)
        {
        this.taxes = value;
        }
    

        public virtual void setTotal(Money value)
        {
        this.total = value;
        }
    

        public virtual String getUserName()
        {
        return this.userName;
        }
    

        public virtual StreetAddress getShippingAddress()
        {
        return this.shippingAddress;
        }
    

        public virtual StreetAddress getBillingAddress()
        {
        return this.billingAddress;
        }
    

        public virtual Payment getPaymentInfo()
        {
        return this.payment;
        }
    

        public virtual String getShipDate()
        {
        return this.shipDate;
        }
    

        public virtual String getOrderDate()
        {
        return this.orderDate;
        }
    

        public virtual String getTransDate()
        {
        return this.transDate;
        }
    

        public virtual String getCancelDate()
        {
        return this.cancelDate;
        }
    

        public virtual String getStatus()
        {
        return this.status;
        }
    

        public virtual Money getSubTotal()
        {
        return this.subTotal;
        }
    

        public virtual Money getShippingCost()
        {
        return this.shippingCost;
        }
    

        public virtual Money getTaxes()
        {
        return this.taxes;
        }
    

        public virtual Money getTotal()
        {
        return this.total;
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.put(UserData.USERNAME, this.userName);
        hashMap.put(OrderHistoryData.ORDERDATE, this.orderDate);
        hashMap.put(OrderHistoryData.SHIPPEDDATE, this.shipDate);
        hashMap.put(OrderHistoryData.TRANSDATE, this.transDate);
        hashMap.put(OrderHistoryData.CANCELDATE, this.cancelDate);
        hashMap.put(OrderHistoryData.ORDERDATEFORMATTED, JR.toString(new Date(JR.longValue(JR.boxLong(this.orderDate)))));
        hashMap.put(OrderHistoryData.SHIPPEDDATEFORMATTED, JR.toString(new Date(JR.longValue(JR.boxLong(this.shipDate)))));
        hashMap.put(OrderHistoryData.TRANSDATEFORMATTED, JR.toString(new Date(JR.longValue(JR.boxLong(this.transDate)))));
        hashMap.put(OrderHistoryData.CANCELDATEFORMATTED, JR.toString(new Date(JR.longValue(JR.boxLong(this.cancelDate)))));
        hashMap.put(OrderHistoryData.STATUS, this.status);
        hashMap.put(OrderHistoryData.SUBTOTAL, JR.toString(this.subTotal));
        hashMap.put(OrderHistoryData.TOTAL, JR.toString(this.total));
        hashMap.put(OrderHistoryData.SHIPPINGCOST, JR.toString(this.shippingCost));
        hashMap.put(OrderHistoryData.TAX, JR.toString(this.taxes));
        return hashMap;
        }
    

        public override Node toXmlNode(Document document)
        {
        HashMap hashMap = this.toHashMap();
        Set keySet = hashMap.keySet();
        Object[] keyArray = keySet.toArray();
        int32 size = ((int32)keyArray.Count);
        Node node = document.createElement(OrderHistoryData.ORDERHISTORY);
        node.appendChild(base.toXmlNode(document));
        Node billingAddressNode = document.createElement(BillingAddressData.BILLINGADDRESS);
        billingAddressNode.appendChild(this.billingAddress.toXmlNode(document));
        Node shippingAddressNode = document.createElement(ShippingAddressData.SHIPPINGADDRESS);
        shippingAddressNode.appendChild(this.shippingAddress.toXmlNode(document));
        node.appendChild(billingAddressNode);
        node.appendChild(shippingAddressNode);
        node.appendChild(this.payment.toXmlNode(document));
        for (int32 i = 0; i < size; i++)
        {
            String name = ((String)(Object)(keyArray[i]));
            String value = ((String)(Object)(hashMap.get(name)));
            value = StringUtil.getInstance().getNonNull(value);
            node.appendChild(ModDomHelper.createNameValueNodes(document, name, value));
        }
        return node;
        }
    

        public override String getPaymentMethod()
        {
        return base.getPaymentMethod();
        }
    }
}

