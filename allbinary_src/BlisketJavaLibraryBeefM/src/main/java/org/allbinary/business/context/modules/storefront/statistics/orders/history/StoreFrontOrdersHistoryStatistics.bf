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

    public class StoreFrontOrdersHistoryStatistics : StoreFrontOrdersHistoryStatisticsInterface
    {
        public Object numberOfOrdersLong;
        public Money subTotalMoney;
        public Money shippingCostMoney;
        public Money taxesMoney;
        public Money totalMoney;
    

        public this(StoreFrontInterface storeFrontInterface)
        {
        this.subTotalMoney = new Money();
        this.shippingCostMoney = new Money();
        this.taxesMoney = new Money();
        this.totalMoney = new Money();
        OrderHistoryEntityInterface orderHistoryEntityInterface = OrderHistoryEntityFactory.getInstance();
        BasicArrayList orderHistoryInterfaceVector = orderHistoryEntityInterface.getStoreOrders(storeFrontInterface);
        int64 numberOfOrders = 0;
        OrderHistoryInterface orderHistoryInterface = null;
        int32 size = orderHistoryInterfaceVector.size();
        for (int32 index = 0; index < size; index++)
        {
            orderHistoryInterface = ((OrderHistoryInterface)(Object)(orderHistoryInterfaceVector.get(index)));
            numberOfOrders = numberOfOrders + 1;
            this.subTotalMoney.add(orderHistoryInterface.getSubTotal());
            this.shippingCostMoney.add(orderHistoryInterface.getShippingCost());
            this.taxesMoney.add(orderHistoryInterface.getTaxes());
            this.totalMoney.add(orderHistoryInterface.getTotal());
        }
        this.numberOfOrdersLong = JR.boxLong(numberOfOrders);
        }
    

        public virtual Object getNumberOfOrders()
        {
        return this.numberOfOrdersLong;
        }
    

        public virtual Money getSubTotal()
        {
        return this.subTotalMoney;
        }
    

        public virtual Money getShippingCost()
        {
        return this.shippingCostMoney;
        }
    

        public virtual Money getTaxes()
        {
        return this.taxesMoney;
        }
    

        public virtual Money getTotal()
        {
        return this.totalMoney;
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        StoreFrontOrdersHistoryStatisticsData storeFrontOrdersHistoryStatisticsData = StoreFrontOrdersHistoryStatisticsData.getInstance();
        hashMap.put(storeFrontOrdersHistoryStatisticsData.NUMBEROFORDERS, JR.toString(this.getNumberOfOrders()));
        hashMap.put(storeFrontOrdersHistoryStatisticsData.SUBTOTAL, JR.toString(this.getSubTotal()));
        hashMap.put(storeFrontOrdersHistoryStatisticsData.SHIPPINGCOST, JR.toString(this.getShippingCost()));
        hashMap.put(storeFrontOrdersHistoryStatisticsData.TAXES, JR.toString(this.getTaxes()));
        hashMap.put(storeFrontOrdersHistoryStatisticsData.TOTAL, JR.toString(this.getTotal()));
        return hashMap;
        }
    

        public virtual BasicArrayList toVector()
        {
        return null;
        }
    

        public virtual Object getKey()
        {
        return null;
        }
    }
}

