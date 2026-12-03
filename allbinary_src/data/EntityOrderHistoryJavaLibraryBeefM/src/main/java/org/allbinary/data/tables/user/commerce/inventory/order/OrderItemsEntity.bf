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

    public class OrderItemsEntity : AbSqlBean, OrderItemsEntityInterface
    {
        public LogUtil logUtil;
        public BasicItemData basicItemData;
        public String tableName;

        public void jfields_OrderItemsEntity()
        {
            this.logUtil = LogUtil.getInstance();
            this.basicItemData = BasicItemData.getInstance();
            this.tableName = "orderitems";
        }
    

        public this() : base(new HistoryDbInitInfo())
        {
            this.jfields_OrderItemsEntity();
        
        this.setTableName(this.tableName);
        }
    

        public virtual void insert(String userName, OrderInterface order)
        {
        BasicArrayList vector = new BasicArrayListD();
        {
            BasketInterface basket = order.getBasket();
            Set items = basket.getIds();
            String ZERO_STRING = TableDataFactory.getInstance().ZERO_STRING;
            String EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING;
            InventoryEntity inventoryEntity = InventoryEntityFactory.getInstance().getInventoryEntityInstance();
            Object[] itemsArray = items.toArray();
            int32 itemsSize = ((int32)itemsArray.Count);
            for (int32 i = 0; i < itemsSize; i++)
            {
                String item = ((String)(Object)(itemsArray[i]));
                ItemInterface itemInterface = inventoryEntity.getItem(item);
                vector = new BasicArrayListD();
                vector.add(new OrderItemIdGenerator().getNext());
                vector.add(order.getId());
                vector.add(TableDataFactory.getInstance().INTEGER_MAX_VALUE_STRING);
                vector.add(userName);
                vector.add(order.getStoreName());
                vector.add(itemInterface.getId());
                vector.add(JR.toString(basket.getNumberOf(item)));
                vector.add(itemInterface.getNewOrUsed());
                vector.add(itemInterface.getSummary());
                vector.add(itemInterface.getDistributor());
                vector.add(itemInterface.getIdUsedByDistributor());
                vector.add(itemInterface.getProducedBy());
                vector.add(itemInterface.getProductionDate());
                vector.add(itemInterface.getStartProductionDate());
                vector.add(itemInterface.getDescription());
                vector.add(itemInterface.getKeywords());
                vector.add(itemInterface.getCategory());
                vector.add(itemInterface.getType());
                vector.add(itemInterface.getSmallImage());
                vector.add(itemInterface.getMediumImage());
                vector.add(itemInterface.getLargeImage());
                vector.add(itemInterface.getWeight());
                vector.add(JR.toString(itemInterface.getPrice()));
                vector.add(itemInterface.getComment());
                vector.add(itemInterface.getCustoms());
                vector.add(itemInterface.getDownloads());
                vector.add(EMPTY_STRING);
                vector.add(EMPTY_STRING);
                vector.add(EMPTY_STRING);
                vector.add(EMPTY_STRING);
                vector.add(EMPTY_STRING);
                vector.add(EMPTY_STRING);
                vector.add(EMPTY_STRING);
                vector.add(EMPTY_STRING);
                vector.add(EMPTY_STRING);
                vector.add(EMPTY_STRING);
                vector.add(EMPTY_STRING);
                vector.add(EMPTY_STRING);
                vector.add(EMPTY_STRING);
                vector.add(ZERO_STRING);
                vector.add(ZERO_STRING);
                vector.add(ZERO_STRING);
                vector.add(ZERO_STRING);
                this.insert(vector);
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.putF(JR.cat("Command Success Added: ", JR.str(items.size())), this, this.INSERT);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(JR.cat("Command Failed: ", JR.str(JR.toString(vector))), this, this.INSERT, e);
            }
        }
        }
    

        public virtual void setStatus(String orderId, String groupId, String status)
        {
        {
            HashMap whereHashMap = StdUtil.getInstance().createHashMap();
            HashMap updateHashMap = StdUtil.getInstance().createHashMap();
            whereHashMap.put(OrderData.ID, orderId);
            whereHashMap.put(ShippingMethodData.GROUP, groupId);
            updateHashMap.put(OrderHistoryData.STATUS, status);
            base.updateWhere(whereHashMap, updateHashMap);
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
    

        public virtual bool isEverythingShipped(String orderId)
        {
        {
            BasicArrayList itemStatusVector = base.getColumnWhere(OrderHistoryData.STATUS, OrderData.ID, orderId);
            int32 size = itemStatusVector.size();
            for (int32 index = 0; index < size; index++)
            {
                String status = ((String)(Object)(itemStatusVector.get(index)));
                if (JString.compareTo(status, OrderHistoryData.SHIPPED) != 0)
                {
                    return false;
                }
            }
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, "isEverythingShipped", e);
            }
            return false;
        }
        }
    

        public virtual BasketReview getBasketReview(String orderId)
        {
        {
            BasketReview basketReview = new BasketReview();
            HashMap keyValues = StdUtil.getInstance().createHashMap();
            keyValues.put(OrderData.ID, orderId);
            BasicArrayList items = base.getRows(keyValues);
            EntryData entryData = EntryData.getInstance();
            if ((items != null) && (items.size() > 0))
            {
                String EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING;
                Object[] itemsArray = items.toArray();
                int32 itemsSize = ((int32)itemsArray.Count);
                for (int32 i = 0; i < itemsSize; i++)
                {
                    HashMap itemHashMap = ((HashMap)(Object)(itemsArray[i]));
                    itemHashMap.put(this.basicItemData.INBASKETS, EMPTY_STRING);
                    itemHashMap.put(entryData.ENABLE, EMPTY_STRING);
                    itemHashMap.put(entryData.TIMECREATED, EMPTY_STRING);
                    itemHashMap.put(entryData.LASTMODIFIED, EMPTY_STRING);
                    itemHashMap.put(this.basicItemData.GROUPS, EMPTY_STRING);
                    itemHashMap.put(this.basicItemData.OPTIONS, EMPTY_STRING);
                    itemHashMap.put(this.basicItemData.PERMISSIONS, EMPTY_STRING);
                    itemHashMap.put(this.basicItemData.SPECIALS, EMPTY_STRING);
                    Item item = new Item(itemHashMap);
                    basketReview.addItem(item);
                }
                return basketReview;
            }
            else
            {
                return null;
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, "getBasketReview", e);
            }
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
        stringBuffer.append_(ShippingMethodData.GROUP);
        stringBuffer.append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_(UserData.USERNAME);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(StoreFrontData.getInstance().NAME);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.ID);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.NUMBER);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.NEWORUSED);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.SUMMARY);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.DISTRIBUTOR);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.IDUSEDBYDISTRIBUTOR);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.PRODUCEDBY);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.PRODUCTIONDATE);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.STARTPRODUCTIONDATE);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.DESCRIPTION);
        stringBuffer.append_(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_(this.basicItemData.KEYWORDS);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.CATEGORY);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.TYPE);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.SMALLIMAGE);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.MEDIUMIMAGE);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.LARGEIMAGE);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.WEIGHT);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(this.basicItemData.PRICE);
        stringBuffer.append_(" VARCHAR(20) NOT NULL,");
        stringBuffer.append_(this.basicItemData.COMMENT);
        stringBuffer.append_(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_(this.basicItemData.CUSTOMS);
        stringBuffer.append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_(this.basicItemData.DOWNLOADS);
        stringBuffer.append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_(ShippingMethodData.COST);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(OrderHistoryData.TAX);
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
        stringBuffer.append_(entryData.SPECIAL);
        stringBuffer.append_(" VARCHAR(255) ,");
        stringBuffer.append_(OrderHistoryData.STATUS);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(OrderHistoryData.CANCELINFO);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(OrderHistoryData.CANCELTYPE);
        stringBuffer.append_(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_(OrderHistoryData.SHIPPEDDATE);
        stringBuffer.append_(" BIGINT(19) UNSIGNED ,");
        stringBuffer.append_(OrderHistoryData.ORDERDATE);
        stringBuffer.append_(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_(OrderHistoryData.TRANSDATE);
        stringBuffer.append_(" BIGINT(19) UNSIGNED ,");
        stringBuffer.append_(OrderHistoryData.CANCELDATE);
        stringBuffer.append_(" BIGINT(19) UNSIGNED ,");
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
    

        public override void insert(BasicArrayList values)
        {
        base.insert(values);
        }
    }
}

