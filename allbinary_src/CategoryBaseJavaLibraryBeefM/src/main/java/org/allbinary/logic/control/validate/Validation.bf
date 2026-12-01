// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

    public class Validation : ValidationInterface
    {
        public CommonStrings commonStrings;

        public this()
        {
            this.jfields_Validation();
        }

        public void jfields_Validation()
        {
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public virtual Object isValid()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual Node toValidationInfoNode(Document document)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual Document toValidationInfoDoc()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual String validationInfo()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    }
}

