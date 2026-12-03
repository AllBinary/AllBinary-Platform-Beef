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

    public class TaxValidationView : ShippingAddressView, ValidationComponentInterface
    {
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
        
        }
    

        public virtual Object isValid()
        {
        ShippingAddressesEntity billingAddressesEntity = new ShippingAddressesEntity(this.getWeblisketSession().getUserName());
        BasicArrayList streetAddressList = billingAddressesEntity.get();
        if (streetAddressList == null)
        {
            return false;
        }
        int32 size = streetAddressList.size();
        for (int32 index = 0; index < size; index++)
        {
            StreetAddress aStreetAddress = ((StreetAddress)(Object)(streetAddressList.get(index)));
            if (JString.compareTo(aStreetAddress.getName(), ShippingAddressData.TAX) == 0)
            {
                this.streetAddress = aStreetAddress;
                return true;
            }
        }
        return false;
        }
    

        public virtual String validationInfo()
        {
        return StringUtil.getInstance().EMPTY_STRING;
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

