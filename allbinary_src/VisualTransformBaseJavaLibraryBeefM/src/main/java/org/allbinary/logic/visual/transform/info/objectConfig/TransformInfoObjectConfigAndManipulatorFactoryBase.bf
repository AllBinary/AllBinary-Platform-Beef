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

    public class TransformInfoObjectConfigAndManipulatorFactoryBase : TransformInfoObjectConfigAndManipulatorFactoryInterface
    {
        public CommonStrings commonStrings;

        public this()
        {
            this.jfields_TransformInfoObjectConfigAndManipulatorFactoryBase();
        }

        public void jfields_TransformInfoObjectConfigAndManipulatorFactoryBase()
        {
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public virtual TransformInfoObjectConfigInterface getInstance(AbeClientInformationInterface abeClientInformation, TransformInfoInterface transformInfoInterface, AbPath objectConfigFileAbPath)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual TransformInfoObjectConfigInterface getInstance(AbeClientInformationInterface abeClientInformation, TransformInfoInterface transformInfoInterface)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual TransformInfoObjectConfigInterface getInstance(AbeClientInformationInterface abeClientInformation, TransformInfoInterface transformInfoInterface, Document document)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    }
}

