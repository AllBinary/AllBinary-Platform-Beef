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

    public class BasicWeightShippingModule : ShippingInterface
    {
        public CommonStrings commonStrings;
        public String name;
        public String description;

        public void jfields_BasicWeightShippingModule()
        {
            this.commonStrings = CommonStrings.getInstance();
            this.name = "Basic Shipping (5 to 7 working days)";
            this.description = "We will soon provide a variety of shipping methods.";
        }
    

        public this()
        {
            this.jfields_BasicWeightShippingModule();
        }
    

        public virtual Money getCost(OrderInterface order)
        {
        BasketInterface basket = order.getBasket();
        Money money = new Money();
        money.add(basket.getTotalWeight());
        money.multiply(1);
        money.add("3.50");
        return money;
        }
    

        public virtual String getDescription()
        {
        return this.description;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    }
}

