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

    public class DeleteValidationView : ShippingAddressView, ValidationComponentInterface
    {
        public String value;
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
        
        TransformInfoHttpInterface httpTransformInfoInterface = ((TransformInfoHttpInterface)(Object)(this.getTransformInfoInterface()));
        this.value = httpTransformInfoInterface.getPageContext().getRequest().getParameter(StreetAddressData.ID);
        }
    

        public virtual Object isValid()
        {
        if (this.getWeblisketSession().getUserName() != null)
        {
            return false;
        }
        ShippingAddressesEntity billingAddressesEntity = new ShippingAddressesEntity(this.getWeblisketSession().getUserName());
        this.streetAddress = billingAddressesEntity.get(JR.boxInteger(this.value));
        if (this.streetAddress == null)
        {
            return false;
        }
        return this.streetAddress.isValid();
        }
    

        public virtual String validationInfo()
        {
        return this.streetAddress.validationInfo();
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

