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

    public class StoreFrontInventoryStatistics : StoreFrontInventoryStatisticsInterface
    {
        public int64 totalNumberOfItems;
        public Money totalInventorySaleValueMoney;
    

        public this(StoreFrontInterface storeFrontInterface)
        {
        this.totalInventorySaleValueMoney = new Money();
        InventoryEntityInterface inventoryEntityInterface = InventoryEntityFactory.getInstance().getInventoryEntityInstance();
        BasicArrayList itemVector = inventoryEntityInterface.getItems(storeFrontInterface);
        int32 size = itemVector.size();
        for (int32 index = 0; index < size; index++)
        {
            ItemInterface itemInterface = ((ItemInterface)(Object)(itemVector.get(index)));
            int32 numberInStock = JInteger.valueOf(itemInterface.getNumber()).intValue();
            this.totalNumberOfItems = this.totalNumberOfItems + numberInStock;
            Money itemPriceMoney = itemInterface.getPrice();
            itemPriceMoney.multiply(numberInStock);
            this.totalInventorySaleValueMoney.add(JR.toString(itemPriceMoney));
        }
        }
    

        public virtual Object getNumber()
        {
        return JR.boxLong(this.totalNumberOfItems);
        }
    

        public virtual Money getTotal()
        {
        return this.totalInventorySaleValueMoney;
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.put(StoreFrontInventoryStatisticsData.getInstance().NUMBEROFITEMS, JR.toString(this.getNumber()));
        hashMap.put(StoreFrontInventoryStatisticsData.getInstance().TOTALVALUE, JR.toString(this.getTotal()));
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

