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

    public class ValidationView : BillingAddressesView, ValidationComponentInterface
    {
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
        
        }
    

        public virtual Object isValid()
        {
        BillingAddressesEntity billingAddressesEntity = new BillingAddressesEntity(this.getWeblisketSession().getUserName());
        this.streetAddresses = billingAddressesEntity.get();
        if (this.streetAddresses == null)
        {
            return false;
        }
        if (this.streetAddresses.size() < 1)
        {
            return false;
        }
        return true;
        }
    

        public virtual String validationInfo()
        {
        return "No Billing Addresses to display.<br />";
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

