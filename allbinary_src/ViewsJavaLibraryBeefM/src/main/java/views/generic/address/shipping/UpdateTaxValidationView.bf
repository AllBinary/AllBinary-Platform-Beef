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

    public class UpdateTaxValidationView : ShippingAddressView, ValidationComponentInterface
    {
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
        
        }
    

        public virtual Object isValid()
        {
        this.streetAddress = new StreetAddress(this.getRequest());
        StoreFrontInterface storeFrontInterface = StoreFrontFactory.getInstance(this.getTransformInfoInterface().getStoreName());
        if (JR.same(TaxFactory.getInstance().getInstance(this.abeClientInformation, storeFrontInterface).isValid(this.streetAddress, storeFrontInterface), false))
        {
            return false;
        }
        ShippingAddressesEntity billingAddressesEntity = new ShippingAddressesEntity(this.getWeblisketSession().getUserName());
        BasicArrayList streetAddressList = billingAddressesEntity.get();
        if (streetAddressList == null)
        {
            return false;
        }
        int32 count = 0;
        int32 size = streetAddressList.size();
        for (int32 index = 0; index < size; index++)
        {
            StreetAddress aStreetAddress = ((StreetAddress)(Object)(streetAddressList.get(index)));
            if (JString.compareTo(aStreetAddress.getName(), ShippingAddressData.TAX) == 0)
            {
                count++;
            }
        }
        if (count != 1)
        {
            return false;
        }
        return true;
        }
    

        public virtual String validationInfo()
        {
        return "Unable to update tax location.";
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

