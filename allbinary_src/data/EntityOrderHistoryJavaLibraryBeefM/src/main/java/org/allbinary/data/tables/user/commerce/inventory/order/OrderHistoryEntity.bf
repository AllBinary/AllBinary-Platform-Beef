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

    public class OrderHistoryEntity : AbSqlBean, OrderHistoryEntityInterface
    {
        public LogUtil logUtil;
        public String tableName;

        public void jfields_OrderHistoryEntity()
        {
            this.logUtil = LogUtil.getInstance();
            this.tableName = "orderhistory";
        }
    

        public this() : base(new HistoryDbInitInfo())
        {
            this.jfields_OrderHistoryEntity();
        
        this.setTableName(this.tableName);
        }
    

        public virtual void insert(String userName, Order order)
        {
        BasicArrayList vector = new BasicArrayListD();
        {
            PaymentInterface paymentInterface = new PaymentEntity().getDefault(userName);
            StreetAddress billingAddress = new BillingAddressesEntity(userName).getDefault();
            StreetAddress shippingAddress = new ShippingAddressesEntity(userName).getDefault();
            AbeClientInformationInterface abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance();
            StoreFrontInterface storeFrontInterface = StoreFrontFactory.getInstance(order.getStoreName());
            ShippingInterface shippingInterface = new ShippingMethods(abeClientInformation, storeFrontInterface).getShippingInterface(order.getShippingMethod());
            Money shippingCost = shippingInterface.getCost(order);
            BasketInterface basketInterface = order.getBasket();
            Money subTotal = basketInterface.getSubTotal();
            Object taxRate = TaxFactory.getInstance().getInstance(abeClientInformation, storeFrontInterface).getTaxRate(shippingAddress, storeFrontInterface);
            Money tax = new Money();
            Money total = new Money();
            total.add(JR.toString(shippingCost));
            total.add(JR.toString(subTotal));
            tax.add(JR.toString(total));
            tax.multiply(taxRate);
            total.add(JR.toString(tax));
            String empty = StringUtil.getInstance().EMPTY_STRING;
            vector.add(new OrderHistoryIdGenerator().getNext());
            String ZERO = TableDataFactory.getInstance().ZERO_STRING;
            vector.add(order.getId());
            vector.add(userName);
            vector.add(order.getStoreName());
            Calendar calendar = Calendar.getInstance();
            String time = JString.newString(JR.toString(JR.boxLong(calendar.getTimeInMillis())));
            vector.add(ZERO);
            vector.add(time);
            vector.add(ZERO);
            vector.add(ZERO);
            vector.add(OrderHistoryData.PREPROCESSING);
            vector.add(order.getPaymentMethod());
            if (paymentInterface != null)
            {
                vector.add(paymentInterface.getName());
                vector.add(paymentInterface.getType());
                vector.add(paymentInterface.getExpiration());
                int32 random = new Random().nextInt(SuperCrypt.KEYMAX);
                vector.add(new SuperCrypt(random).encrypt(paymentInterface.getNumber()));
                vector.add(JR.toString(JR.boxInteger(random)));
            }
            else
            {
                vector.add(empty);
                vector.add(empty);
                vector.add(empty);
                vector.add(empty);
                vector.add(ZERO);
            }
            if (billingAddress != null)
            {
                vector.add(billingAddress.getName());
                vector.add(billingAddress.getStreet());
                vector.add(billingAddress.getCity());
                vector.add(billingAddress.getState());
                vector.add(billingAddress.getCode());
                vector.add(billingAddress.getCountry());
            }
            else
            {
                vector.add(empty);
                vector.add(empty);
                vector.add(empty);
                vector.add(empty);
                vector.add(empty);
                vector.add(empty);
            }
            if (shippingAddress != null)
            {
                vector.add(shippingAddress.getName());
                vector.add(shippingAddress.getStreet());
                vector.add(shippingAddress.getCity());
                vector.add(shippingAddress.getState());
                vector.add(shippingAddress.getCode());
                vector.add(shippingAddress.getCountry());
            }
            else
            {
                vector.add(empty);
                vector.add(empty);
                vector.add(empty);
                vector.add(empty);
                vector.add(empty);
                vector.add(empty);
            }
            vector.add(order.getShippingMethod());
            vector.add(JR.toString(subTotal));
            vector.add(JR.toString(shippingCost));
            vector.add(JR.toString(tax));
            vector.add(JR.toString(total));
            vector.add(order.getSpecial());
            vector.add(order.getUserComments());
            vector.add(order.getUserCancelComments());
            vector.add(order.getStoreComments());
            vector.add(order.getStoreCancelComments());
            this.insert(vector);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, this.INSERT);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(JR.cat("Command Failed: ", JR.str(vector)), this, this.INSERT, e);
            }
        }
        }
    

        public override void insert(BasicArrayList values)
        {
        {
            base.insert(values);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, this.INSERT);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.INSERT, e);
            }
        }
        }
    

        public virtual void setStatus(String orderId, String status)
        {
        {
            Calendar calendar = Calendar.getInstance();
            String time = JString.newString(JR.toString(JR.boxLong(calendar.getTimeInMillis())));
            HashMap updateHashMap = StdUtil.getInstance().createHashMap();
            updateHashMap.put(OrderHistoryData.STATUS, status);
            if (JString.compareTo(status, OrderHistoryData.CANCELLED) == 0)
            {
                updateHashMap.put(OrderHistoryData.CANCELDATE, time);
            }
            else if (JString.compareTo(status, OrderHistoryData.SHIPPED) == 0)
            {
                updateHashMap.put(OrderHistoryData.SHIPPEDDATE, time);
            }
            base.updateWhere(OrderData.ID, orderId, updateHashMap);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, "setStatus", e);
            }
        }
        }
    

        public virtual void setPaymentMethod(String orderId, String paymentMethod)
        {
        {
            Calendar calendar = Calendar.getInstance();
            String time = JString.newString(JR.toString(JR.boxLong(calendar.getTimeInMillis())));
            HashMap updateHashMap = StdUtil.getInstance().createHashMap();
            updateHashMap.put(PaymentData.METHOD, paymentMethod);
            updateHashMap.put(OrderHistoryData.TRANSDATE, time);
            base.updateWhere(OrderData.ID, orderId, updateHashMap);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, "setPaymentMethod", e);
            }
        }
        }
    

        public virtual BasicArrayList getStoreOrders(StoreFrontInterface storeFrontInterface)
        {
        BasicArrayList orderReviewVector = new BasicArrayListD();
        HashMap whereHashMap = StdUtil.getInstance().createHashMap();
        whereHashMap.put(StoreFrontData.getInstance().NAME, storeFrontInterface.getName());
        BasicArrayList orderHashMapVector = base.getRows(whereHashMap);
        int32 size = orderHashMapVector.size();
        for (int32 i = 0; i < size; i++)
        {
            HashMap orderReviewHashMap = ((HashMap)(Object)(orderHashMapVector.get(i)));
            OrderHistory orderReview = new OrderHistory(new Basket(), orderReviewHashMap);
            orderReviewVector.add(orderReview);
        }
        return orderReviewVector;
        }
    

        public virtual BasicArrayList getOrders(String userName)
        {
        BasicArrayList orderReviewVector = new BasicArrayListD();
        HashMap whereHashMap = StdUtil.getInstance().createHashMap();
        whereHashMap.put(UserData.USERNAME, userName);
        BasicArrayList orderHashMapVector = base.getRows(whereHashMap);
        int32 size = orderHashMapVector.size();
        for (int32 index = 0; index < size; index++)
        {
            HashMap orderReviewHashMap = ((HashMap)(Object)(orderHashMapVector.get(index)));
            OrderHistory orderReview = new OrderHistory(new Basket(), orderReviewHashMap);
            orderReviewVector.add(orderReview);
        }
        return orderReviewVector;
        }
    

        public virtual BasicArrayList getOrders(String status, String fromDate, String toDate)
        {
        BasicArrayList orderReviewVector = new BasicArrayListD();
        HashMap whereHashMap = StdUtil.getInstance().createHashMap();
        whereHashMap.put(OrderHistoryData.STATUS, status);
        BasicArrayList orderHashMapVector = base.getRowsWhereBetween(whereHashMap, OrderHistoryData.ORDERDATE, fromDate, toDate);
        int32 size = orderHashMapVector.size();
        for (int32 index = 0; index < size; index++)
        {
            HashMap orderReviewHashMap = ((HashMap)(Object)(orderHashMapVector.get(index)));
            OrderHistory orderReview = new OrderHistory(new Basket(), orderReviewHashMap);
            orderReviewVector.add(orderReview);
        }
        return orderReviewVector;
        }
    

        public virtual BasicArrayList getOrders(String fromDate, String toDate)
        {
        BasicArrayList orderReviewVector = new BasicArrayListD();
        BasicArrayList orderHashMapVector = base.getRowsWhereBetween(OrderHistoryData.ORDERDATE, fromDate, toDate);
        int32 size = orderHashMapVector.size();
        for (int32 index = 0; index < size; index++)
        {
            HashMap orderReviewHashMap = ((HashMap)(Object)(orderHashMapVector.get(index)));
            OrderHistory orderReview = new OrderHistory(new Basket(), orderReviewHashMap);
            orderReviewVector.add(orderReview);
        }
        return orderReviewVector;
        }
    

        public virtual OrderHistory getOrder(String id)
        {
        HashMap whereHashMap = StdUtil.getInstance().createHashMap();
        whereHashMap.put(OrderData.ID, id);
        HashMap orderReviewHashMap = base.getRow(whereHashMap);
        if (orderReviewHashMap != null)
        {
            OrderHistory orderHistory = new OrderHistory(new Basket(), orderReviewHashMap);
            return orderHistory;
        }
        else
        {
            return null;
        }
        }
    

        public String createTableStatement()
        {
        EntryData entryData = EntryData.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("CREATE TABLE ");
        stringBuffer.append_(this.tableName);
        stringBuffer.append_(" (");
        stringBuffer.append_(entryData.ID);
        stringBuffer.append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_(OrderData.ID);
        stringBuffer.append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_(UserData.USERNAME);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(StoreFrontData.getInstance().NAME);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(OrderHistoryData.SHIPPEDDATE);
        stringBuffer.append_(" BIGINT(19) UNSIGNED ,");
        stringBuffer.append_(OrderHistoryData.ORDERDATE);
        stringBuffer.append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_(OrderHistoryData.TRANSDATE);
        stringBuffer.append_(" BIGINT(19) UNSIGNED ,");
        stringBuffer.append_(OrderHistoryData.CANCELDATE);
        stringBuffer.append_(" BIGINT(19) UNSIGNED ,");
        stringBuffer.append_(OrderHistoryData.STATUS);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(PaymentData.METHOD);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(PaymentData.NAME);
        stringBuffer.append_(" VARCHAR(255) ,");
        stringBuffer.append_(PaymentData.TYPE);
        stringBuffer.append_(" VARCHAR(255) ,");
        stringBuffer.append_(PaymentData.EXPIRATION);
        stringBuffer.append_(" VARCHAR(255) ,");
        stringBuffer.append_(PaymentData.NUMBER);
        stringBuffer.append_(" VARCHAR(255) ,");
        stringBuffer.append_(entryData.ENCRYPTION);
        stringBuffer.append_(" BIGINT(19) UNSIGNED ,");
        stringBuffer.append_(BillingAddressData.NAME);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(BillingAddressData.STREET);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(BillingAddressData.CITY);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(BillingAddressData.STATE);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(BillingAddressData.CODE);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(BillingAddressData.COUNTRY);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(ShippingAddressData.NAME);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(ShippingAddressData.STREET);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(ShippingAddressData.CITY);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(ShippingAddressData.STATE);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(ShippingAddressData.CODE);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(ShippingAddressData.COUNTRY);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(ShippingMethodData.NAME);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(OrderHistoryData.SUBTOTAL);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(OrderHistoryData.SHIPPINGCOST);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(OrderHistoryData.TAX);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(OrderHistoryData.TOTAL);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(entryData.SPECIAL);
        stringBuffer.append_(" VARCHAR(255) ,");
        stringBuffer.append_(OrderData.CUSTOMERCOMMENT);
        stringBuffer.append_(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_(OrderData.CUSTOMERCANCELCOMMENT);
        stringBuffer.append_(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_(OrderData.STORECOMMENT);
        stringBuffer.append_(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_(OrderData.STORECANCELCOMMENT);
        stringBuffer.append_(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_("PRIMARY KEY(");
        stringBuffer.append_(entryData.ID);
        stringBuffer.append_(") )");
        return JR.toString(stringBuffer);
        }
    

        public virtual String createTable()
        {
        return base.createTable(this.createTableStatement());
        }
    

        public override String dropTable()
        {
        return base.dropTable();
        }
    

        public virtual void update(HashMap whereHashMap, HashMap orderHashMap)
        {
        {
            this.updateWhere(whereHashMap, orderHashMap);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return; }
        }
        }
    }
}

