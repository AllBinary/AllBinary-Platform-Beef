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

    public class ThemesValidation : Validation, DomNodeInterface
    {
        public BasicArrayList themeVector;
    

        public this()
        {
        this.themeVector = new BasicArrayListD();
        }
    

        public this(Node node)
        {
        }
    

        public this(HashMap hashMap)
        {
        }
    

        public override Object isValid()
        {
        return true;
        }
    

        public override String validationInfo()
        {
        return null;
        }
    

        public override Document toValidationInfoDoc()
        {
        return null;
        }
    

        public override Node toValidationInfoNode(Document document)
        {
        return null;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        Node node = document.createElement(ThemesData.getInstance().NAME);
        int32 size = this.themeVector.size();
        for (int32 i = 0; i < size; i++)
        {
            DomNodeInterface themeDomNodeInterface = ((DomNodeInterface)(Object)(this.themeVector.get(i)));
            node.appendChild(themeDomNodeInterface.toXmlNode(document));
        }
        return node;
        }
    }
}

