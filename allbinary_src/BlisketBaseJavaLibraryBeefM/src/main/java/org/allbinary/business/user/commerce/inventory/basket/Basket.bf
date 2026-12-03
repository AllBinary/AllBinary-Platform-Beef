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

    public class Basket : BasketInterface, Serializable
    {
        public HashMap items;

        public void jfields_Basket()
        {
            this.items = StdUtil.getInstance().createHashMap();
        }
    

        public this()
        {
            this.jfields_Basket();
        }
    

        public virtual void addItem(String id, String num)
        {
        if (this.items.containsKey(id))
        {
            String oldNumStr = JString.newString(((String)(Object)(this.items.get(id))));
            Object oldNumInt = JInteger.valueOf(oldNumStr);
            Object numInt = JInteger.valueOf(num);
            Object newNumInt = JR.boxInteger(JR.intValue(oldNumInt) + JR.intValue(numInt));
            this.items.put(id, JR.toString(newNumInt));
        }
        else
        {
            this.items.put(id, num);
        }
        }
    

        public virtual void removeItem(String id)
        {
        this.items.remove(id);
        }
    

        public virtual void adjustItem(String id, String num)
        {
        if (JInteger.valueOf(num).intValue() > 0)
        {
            this.items.put(id, num);
        }
        else
        {
            this.items.remove(id);
        }
        }
    

        public virtual String getTotalWeight()
        {
        HashMap itemsAndNumberInBasket = this.getItems();
        Money totalWeight = new Money();
        if (itemsAndNumberInBasket.size() > 0)
        {
            Set items = itemsAndNumberInBasket.keySet();
            String product = null;
            Object weightFloat = null;
            Object[] itemArray = items.toArray();
            int32 size = ((int32)itemArray.Count);
            for (int32 index = 0; index < size; index++)
            {
                product = JString.newString(((String)(Object)(itemArray[index])));
                weightFloat = JR.boxFloat(new InventoryEntity().getWeight(product));
                weightFloat = JR.boxFloat(JR.floatValue(this.getNumberOf(product)) * JR.floatValue(weightFloat));
                totalWeight.add(JR.toString(weightFloat));
            }
        }
        return JR.toString(totalWeight);
        }
    

        public virtual Object getNumberOfItems()
        {
        return JR.boxInteger(this.items.size());
        }
    

        public virtual Set getIds()
        {
        Set set = this.items.keySet();
        return set;
        }
    

        public virtual HashMap getItems()
        {
        return this.items;
        }
    

        public virtual Object getNumberOf(String product)
        {
        String numStr = ((String)(Object)(this.items.get(product)));
        return JInteger.valueOf(numStr);
        }
    

        public virtual Money getSubTotal()
        {
        HashMap itemsAndNumberInBasket = this.getItems();
        Money subTotal = new Money();
        if (itemsAndNumberInBasket.size() > 0)
        {
            Set items = itemsAndNumberInBasket.keySet();
            InventoryEntityFactory inventoryEntityFactory = InventoryEntityFactory.getInstance();
            InventoryEntity inventoryEntity = ((InventoryEntity)(Object)(inventoryEntityFactory.getInventoryEntityInstance()));
            Object[] itemArray = items.toArray();
            int32 size = ((int32)itemArray.Count);
            for (int32 index = 0; index < size; index++)
            {
                String product = JString.newString(((String)(Object)(itemArray[index])));
                ItemInterface itemInterface = inventoryEntity.getItem(product);
                Money productTotal = itemInterface.getPrice();
                productTotal.multiply(JR.intValue(this.getNumberOf(product)));
                subTotal.add(JR.toString(productTotal));
            }
        }
        return subTotal;
        }
    }
}

