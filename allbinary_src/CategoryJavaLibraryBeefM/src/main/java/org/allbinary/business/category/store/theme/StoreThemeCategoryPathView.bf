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

    public class StoreThemeCategoryPathView : CategoryView, DomNodeInterface
    {
    

        public this(StoreThemeCategoryInterface categoryInterface) : base(((StoreThemeCategoryInterface)(Object)(categoryInterface)))
        {
        
        }
    

        public override Node toXmlNode(Document document)
        {
        Node node = base.toXmlNode(document);
        StoreThemeCategoryInterface storeThemeCategoryInterface = ((StoreThemeCategoryInterface)(Object)(this.getCategoryInterface()));
        Object[] themeArray = storeThemeCategoryInterface.getThemes().toArray();
        int32 size = ((int32)themeArray.Count);
        for (int32 i = 0; i < size; i++)
        {
            ThemeValidation themeValidation = ((ThemeValidation)(Object)(themeArray[i]));
            DomNodeInterface domNodeInterface = ((DomNodeInterface)(Object)(new ThemePropertiesView(((ThemeInterface)(Object)(themeValidation)))));
            node.appendChild(domNodeInterface.toXmlNode(document));
        }
        return node;
        }
    }
}

