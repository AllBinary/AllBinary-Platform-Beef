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

    public class EditCssStyleValidation : CssStyleValidation, ValidationInterface, DomNodeInterface
    {
    

        public this()
        {
        }
    

        public this(Document document) : base(document)
        {
        
        }
    

        public this(HashMap hashMap) : base(hashMap)
        {
        
        }
    

        public override Object isValid()
        {
        return base.isValid();
        }
    

        public override String validationInfo()
        {
        return base.validationInfo();
        }
    

        public override Document toValidationInfoDoc()
        {
        return null;
        }
    

        public override Node toValidationInfoNode(Document document)
        {
        return null;
        }
    

        public override Node toXmlNode(Document document)
        {
        Node node = document.createElement(StylesData.getInstance().NAME);
        Node styleNode = document.createElement(StyleData.getInstance().NAME);
        node.appendChild(styleNode);
        styleNode.appendChild(new ColorsView().toXmlNode(document));
        int32 size = this.cssStyleElementVector.size();
        for (int32 i = 0; i < size; i++)
        {
            DomNodeInterface styleDomNodeInterface = ((DomNodeInterface)(Object)(this.cssStyleElementVector.get(i)));
            styleNode.appendChild(styleDomNodeInterface.toXmlNode(document));
        }
        return node;
        }
    }
}

