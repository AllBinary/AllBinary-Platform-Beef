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

    public class TransformInfoCustomUriTransformer : BasicTransformer
    {
    

        public this(AbeClientInformationInterface abeClientInformation, TransformInfoInterface transformInfoInterface) : base(abeClientInformation, transformInfoInterface)
        {
        
        TransformInfoObjectConfigInterface transformInfoObjectConfigInterface = ((TransformInfoObjectConfigInterface)(Object)(TransformInfoObjectConfigAndManipulatorFactory.getInstance().getInstance(abeClientInformation, transformInfoInterface)));
        this.setURIResolver(((URIResolver)(Object)(new CustomUriResolver(transformInfoObjectConfigInterface.getImportUriPath(), ((BasicUriResolver)(Object)(this.getURIResolver()))))));
        }
    }
}

