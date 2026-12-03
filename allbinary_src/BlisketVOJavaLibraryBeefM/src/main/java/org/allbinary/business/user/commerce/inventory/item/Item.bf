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

    public class Item : BasicItem, OrderItemInterface
    {
        public String group;
        public String tax;
        public String shippingType;
        public String shippingCost;
        public String shippedDate;
        public StreetAddress shippingAddress;
        public String special;
    

        public this(HashMap itemHashMap) : base(itemHashMap)
        {
        
        this.setData(itemHashMap);
        }
    

        public this()
        {
        String EMPTY = StringUtil.getInstance().EMPTY_STRING;
        this.group = EMPTY;
        this.tax = EMPTY;
        this.shippingType = EMPTY;
        this.shippingCost = EMPTY;
        this.shippingAddress = new StreetAddress();
        }
    

        public void setData(HashMap itemHashMap)
        {
        this.group = ((String)(Object)(itemHashMap.get(ShippingMethodData.GROUP)));
        this.tax = ((String)(Object)(itemHashMap.get(OrderHistoryData.TAX)));
        this.shippingType = ((String)(Object)(itemHashMap.get(ShippingMethodData.NAME)));
        this.shippingCost = ((String)(Object)(itemHashMap.get(ShippingMethodData.COST)));
        this.shippedDate = ((String)(Object)(itemHashMap.get(OrderHistoryData.SHIPPEDDATE)));
        itemHashMap.put(StreetAddressData.NAME, itemHashMap.get(ShippingAddressData.NAME));
        itemHashMap.put(StreetAddressData.STREET, itemHashMap.get(ShippingAddressData.STREET));
        itemHashMap.put(StreetAddressData.CITY, itemHashMap.get(ShippingAddressData.CITY));
        itemHashMap.put(StreetAddressData.STATE, itemHashMap.get(ShippingAddressData.STATE));
        itemHashMap.put(StreetAddressData.CODE, itemHashMap.get(ShippingAddressData.CODE));
        itemHashMap.put(StreetAddressData.COUNTRY, itemHashMap.get(ShippingAddressData.COUNTRY));
        this.shippingAddress = new StreetAddress(itemHashMap);
        }
    

        public virtual void setGroup(String value)
        {
        this.group = value;
        }
    

        public virtual void setTax(String value)
        {
        this.tax = value;
        }
    

        public virtual void setShippingType(String value)
        {
        this.shippingType = value;
        }
    

        public virtual void setShippingCost(String value)
        {
        this.shippingCost = value;
        }
    

        public virtual void setShippingAddress(StreetAddress value)
        {
        this.shippingAddress = value;
        }
    

        public virtual void setSpecial(String value)
        {
        this.special = value;
        }
    

        public virtual String getGroup()
        {
        return this.group;
        }
    

        public virtual String getTax()
        {
        return this.tax;
        }
    

        public virtual String getShippingType()
        {
        return this.shippingType;
        }
    

        public virtual String getShippingCost()
        {
        return this.shippingCost;
        }
    

        public virtual StreetAddress getShippingAddress()
        {
        return this.shippingAddress;
        }
    

        public virtual String getSpecial()
        {
        return this.special;
        }
    

        public override HashMap toHashMap()
        {
        HashMap hashMap = base.toHashMap();
        hashMap.put(ShippingMethodData.GROUP, this.group);
        hashMap.put(OrderHistoryData.TAX, this.tax);
        hashMap.put(ShippingMethodData.NAME, this.shippingType);
        hashMap.put(ShippingMethodData.COST, this.shippingCost);
        hashMap.put(OrderHistoryData.SHIPPEDDATE, this.shippedDate);
        hashMap.put(EntryData.getInstance().SPECIAL, this.special);
        return hashMap;
        }
    }
}

