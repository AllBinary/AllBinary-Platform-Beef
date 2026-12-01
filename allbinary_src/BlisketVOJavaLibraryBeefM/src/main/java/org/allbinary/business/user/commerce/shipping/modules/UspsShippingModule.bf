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

    public class UspsShippingModule : ShippingInterface
    {
        public String name;
        public String description;

        public void jfields_UspsShippingModule()
        {
            this.name = "USPS";
            this.description = "Snail Mail";
        }
    

        public this()
        {
            this.jfields_UspsShippingModule();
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

