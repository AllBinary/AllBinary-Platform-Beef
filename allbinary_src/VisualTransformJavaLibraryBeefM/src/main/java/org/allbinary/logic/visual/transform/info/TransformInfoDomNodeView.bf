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

    public class TransformInfoDomNodeView : TransformInfoDomNode, DomNodeInterface
    {
    

        public this(TransformInfoInterface transformInfoInterface, String mapping) : base(transformInfoInterface, mapping)
        {
        
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
        
        }
    

        public this(String name, String mappedName) : base(name, mappedName)
        {
        
        }
    

        public this(String name) : base(name, null)
        {
        
        }
    

        public virtual Node toXmlNode(Document document)
        {
        TransformInfoData transformInfoData = TransformInfoData.getInstance();
        Node subViewNode = document.createElement(transformInfoData.NAME);
        Attr viewNameAttr = document.createAttribute(transformInfoData.NAME);
        viewNameAttr.setValue(this.getTransformInfoInterface().getName());
        NamedNodeMap componentNodeAttributes = subViewNode.getAttributes();
        componentNodeAttributes.setNamedItem(viewNameAttr);
        if (this.getMappedName() != null)
        {
            Attr mappedNameAttr = document.createAttribute(transformInfoData.MAPPED);
            mappedNameAttr.setValue(this.getMappedName());
            componentNodeAttributes.setNamedItem(mappedNameAttr);
        }
        return subViewNode;
        }
    }
}

