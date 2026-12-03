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

    public class FileDomDataModel : DomNodeInterface
    {
        public AbFile file;
    

        public this(AbFile file)
        {
        this.file = file;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        TableMappingInterface tableMappingInterface = ((TableMappingInterface)(Object)(new FileTableMapping(this.file)));
        HashMap hashMap = tableMappingInterface.toHashMap();
        return ModDomHelper.createNodeWithValueNodes(document, "file", hashMap);
        }
    }
}

