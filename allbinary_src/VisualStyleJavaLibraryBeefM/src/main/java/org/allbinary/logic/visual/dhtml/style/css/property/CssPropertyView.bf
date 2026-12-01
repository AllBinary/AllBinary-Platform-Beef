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

    public class CssPropertyView : DomNodeInterface
    {
        public CommonStrings commonStrings;
        public CssProperty cssProperty;

        public void jfields_CssPropertyView()
        {
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(String name)
        {
            this.jfields_CssPropertyView();
        this.cssProperty = new CssProperty(name);
        }
    

        public this(Node node)
        {
            this.jfields_CssPropertyView();
        this.cssProperty = new CssProperty(node);
        }
    

        public this(CssProperty cssProperty)
        {
            this.jfields_CssPropertyView();
        this.cssProperty = cssProperty;
        }
    

        public virtual CssProperty getProperty()
        {
        return this.cssProperty;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        return this.cssProperty.toXmlNode(document);
        }
    }
}

