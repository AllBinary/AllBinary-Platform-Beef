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

    public class SelectExistingValidationView : HttpStoreComponentView, ValidationComponentInterface
    {
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
        
        }
    

        public virtual Object isValid()
        {
        return true;
        }
    

        public virtual Document toValidationInfoDoc()
        {
        return null;
        }
    

        public virtual Node toValidationInfoNode(Document document)
        {
        return null;
        }
    

        public virtual String validationInfo()
        {
        { JR.Throw(new JException("validationInfo")); return default; }
        }
    

        public override Document toXmlDoc()
        {
        return null;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        return null;
        }
    

        public override String view()
        {
        return new SelectExistingView(this.getTransformInfoInterface()).view();
        }
    

        public override TransformInfoInterface getTransformInfoInterface()
        {
        return base.getTransformInfoInterface();
        }
    }
}

