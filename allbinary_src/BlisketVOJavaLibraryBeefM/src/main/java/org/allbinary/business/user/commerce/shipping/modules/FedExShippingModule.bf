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

    public class FedExShippingModule : ShippingInterface
    {
        public String name;
        public String description;

        public void jfields_FedExShippingModule()
        {
            this.name = "FedEx";
            this.description = "Fast Mail";
        }
    

        public this()
        {
            this.jfields_FedExShippingModule();
        }
    

        public virtual Money getCost(OrderInterface order)
        {
        return new Money();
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

