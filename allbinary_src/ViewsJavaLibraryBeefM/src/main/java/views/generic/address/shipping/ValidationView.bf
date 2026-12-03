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

    public class ValidationView : ShippingAddressesView, ValidationComponentInterface
    {
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
        
        }
    

        public virtual Object isValid()
        {
        ShippingAddressesEntity billingAddressesEntity = new ShippingAddressesEntity(this.getWeblisketSession().getUserName());
        this.streetAddressList = billingAddressesEntity.get();
        if (this.streetAddressList == null)
        {
            return false;
        }
        int32 size = this.streetAddressList.size();
        for (int32 index = 0; index < size; index++)
        {
            StreetAddress streetAddress = ((StreetAddress)(Object)(this.streetAddressList.get(index)));
            if (JR.same(streetAddress.isValid(), false))
            {
                this.streetAddressList.remove(streetAddress);
            }
        }
        if (this.streetAddressList.size() < 1)
        {
            return false;
        }
        return true;
        }
    

        public virtual String validationInfo()
        {
        return "No Shipping Addresses to display.<br />";
        }
    

        public virtual Document toValidationInfoDoc()
        {
        return null;
        }
    

        public virtual Node toValidationInfoNode(Document document)
        {
        return null;
        }
    

        public override TransformInfoInterface getTransformInfoInterface()
        {
        return base.getTransformInfoInterface();
        }
    }
}

