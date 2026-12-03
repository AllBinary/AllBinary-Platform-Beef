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

    public class Order : OrderInterface, Serializable
    {
        public BasketInterface basket;
        public String paymentMethod;
        public String shippingType;
        public String storeName;
        public String special;
        public String id;
        public String userComment;
        public String userCancelComment;
        public String storeComment;
        public String storeCancelComment;
    

        public this(BasketInterface basket)
        {
        this.basket = basket;
        this.id = null;
        this.shippingType = StringUtil.getInstance().EMPTY_STRING;
        }
    

        public this(String storeName, BasketInterface basket, String id, String shippingType, String special, String paymentMethod)
        {
        this.storeName = storeName;
        this.basket = basket;
        this.id = id;
        this.shippingType = shippingType;
        this.special = special;
        this.paymentMethod = paymentMethod;
        }
    

        public virtual Object isIdValid()
        {
        if ((((this.getId() == null) || (JString.compareTo(this.getId(), StringUtil.getInstance().EMPTY_STRING) == 0)) || (JString.length(this.getId()) > OrderHistoryData.MAXIDLEN)) || (!(StringValidationUtil.getInstance().isNumber(this.getId()))))
        {
            return false;
        }
        return true;
        }
    

        public virtual Object isValid()
        {
        return true;
        }
    

        public virtual String getIdValidationInfo()
        {
        String EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING;
        if ((((this.getId() == null) || (JString.compareTo(this.getId(), EMPTY_STRING) == 0)) || (JString.length(this.getId()) > OrderHistoryData.MAXIDLEN)) || (!(StringValidationUtil.getInstance().isNumber(this.getId()))))
        {
            return JR.cat(JR.cat("Please enter a valid order Id < ", JR.str(OrderHistoryData.MAXIDLEN)), " digits in length.<br>");
        }
        return EMPTY_STRING;
        }
    

        public virtual void setShippingMethod(String shippingType)
        {
        this.shippingType = shippingType;
        }
    

        public virtual void setPaymentMethod(String value)
        {
        this.paymentMethod = value;
        }
    

        public virtual void setSpecial(String special)
        {
        this.special = special;
        }
    

        public virtual void setId(String value)
        {
        this.id = value;
        }
    

        public virtual void setStoreName(String value)
        {
        this.storeName = value;
        }
    

        public virtual void setUserComments(String value)
        {
        this.userComment = value;
        }
    

        public virtual void setUserCancelComments(String value)
        {
        this.userCancelComment = value;
        }
    

        public virtual void setStoreComments(String value)
        {
        this.storeComment = value;
        }
    

        public virtual void setStoreCancelComments(String value)
        {
        this.storeCancelComment = value;
        }
    

        public virtual BasketInterface getBasket()
        {
        return this.basket;
        }
    

        public virtual String getShippingMethod()
        {
        return this.shippingType;
        }
    

        public virtual String getPaymentMethod()
        {
        return this.paymentMethod;
        }
    

        public virtual String getSpecial()
        {
        return this.special;
        }
    

        public virtual String getId()
        {
        return this.id;
        }
    

        public virtual String getStoreName()
        {
        return this.storeName;
        }
    

        public virtual String getUserComments()
        {
        return this.userComment;
        }
    

        public virtual String getUserCancelComments()
        {
        return this.userCancelComment;
        }
    

        public virtual String getStoreComments()
        {
        return this.storeComment;
        }
    

        public virtual String getStoreCancelComments()
        {
        return this.storeCancelComment;
        }
    

        public virtual String reviewOrder(String paymentMethod)
        {
        return "Create your own Order.reviewOrder";
        }
    

        public virtual String viewOrder(String paymentMethod)
        {
        return "Create your own Order.viewOrder";
        }
    

        public virtual String emailOrder(String userName, String paymentMethod, StoreFrontInterface storeFrontInterface)
        {
        return "Create your own Order.emailOrder";
        }
    

        public virtual HashMap toHashMapOrder()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.put(PaymentData.METHOD, this.paymentMethod);
        hashMap.put(ShippingMethodData.NAME, this.shippingType);
        hashMap.put(StoreFrontData.getInstance().NAME, this.storeName);
        hashMap.put(EntryData.getInstance().SPECIAL, this.special);
        hashMap.put(OrderData.ID, this.id);
        hashMap.put(OrderData.CUSTOMERCOMMENT, this.userComment);
        hashMap.put(OrderData.CUSTOMERCANCELCOMMENT, this.userCancelComment);
        hashMap.put(OrderData.STORECOMMENT, this.storeComment);
        hashMap.put(OrderData.STORECANCELCOMMENT, this.storeCancelComment);
        return hashMap;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        HashMap hashMap = this.toHashMapOrder();
        Set keySet = hashMap.keySet();
        Object[] keyArray = keySet.toArray();
        int32 size = ((int32)keyArray.Count);
        Node node = document.createElement(OrderData.ORDER);
        for (int32 i = 0; i < size; i++)
        {
            String name = ((String)(Object)(keyArray[i]));
            String value = ((String)(Object)(hashMap.get(name)));
            value = StringUtil.getInstance().getNonNull(value);
            node.appendChild(ModDomHelper.createNameValueNodes(document, name, value));
        }
        return node;
        }
    }
}

