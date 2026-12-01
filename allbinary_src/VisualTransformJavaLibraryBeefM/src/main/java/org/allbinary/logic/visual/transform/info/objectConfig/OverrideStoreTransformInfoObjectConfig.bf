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

    public class OverrideStoreTransformInfoObjectConfig : GenericStoreTransformInfoObjectConfig
    {
    

        public this(AbeClientInformationInterface abeClientInformation, TransformInfoInterface transformInfoInterface) : base(abeClientInformation, transformInfoInterface)
        {
        
        }
    

        public this(AbeClientInformationInterface abeClientInformation, TransformInfoInterface transformInfoInterface, Document document) : base(abeClientInformation, transformInfoInterface, document)
        {
        
        this.setDocument(this.generate(this.toXmlDoc()));
        }
    

        public this(AbeClientInformationInterface abeClientInformation, TransformInfoInterface transformInfoInterface, String name, String type) : base(abeClientInformation, transformInfoInterface, name, type)
        {
        
        this.setDocument(this.generate(this.toXmlDoc()));
        }
    

        public override Document generate(Document objectConfigDocument)
        {
        Document newObjectConfigDocument = base.generate(objectConfigDocument);
        return newObjectConfigDocument;
        }
    }
}

