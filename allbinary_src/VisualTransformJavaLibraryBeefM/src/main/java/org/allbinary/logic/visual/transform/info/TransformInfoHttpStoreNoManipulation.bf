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

    public class TransformInfoHttpStoreNoManipulation : TransformInfoHttpStore
    {
    

        public this(HashMap propertiesHashMap, PageContext pageContext) : base(propertiesHashMap, pageContext)
        {
        
        }
    

        public override void setObjectConfigFile(String value)
        {
        this.setObjectConfigFileName(value);
        this.setObjectConfigInterface(TransformInfoObjectConfigNoManipulationFactory.getInstance().getInstance(this, this.getObjectConfigFilePath()));
        }
    

        public override void setObjectConfig(String value)
        {
        { JR.Throw(new JException("Should not set from config")); return; }
        }
    }
}

