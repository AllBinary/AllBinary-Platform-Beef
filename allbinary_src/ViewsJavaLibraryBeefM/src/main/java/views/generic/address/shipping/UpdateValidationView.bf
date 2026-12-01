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

    public class UpdateValidationView : ShippingAddressView, ValidationComponentInterface
    {
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
        
        }
    

        public virtual Object isValid()
        {
        this.streetAddress = new StreetAddress(this.getRequest());
        if (JR.same(this.streetAddress.isValid(), false))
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

