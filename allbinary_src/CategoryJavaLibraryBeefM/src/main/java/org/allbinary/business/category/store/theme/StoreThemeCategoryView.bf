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

    public class StoreThemeCategoryView : CategoryView, DomNodeInterface
    {
    

        public this(StoreThemeCategoryInterface categoryInterface) : base(((StoreThemeCategoryInterface)(Object)(categoryInterface)))
        {
        
        }
    

        public override Node toXmlNode(Document document)
        {
        Node node = base.toXmlNode(document);
        StoreThemeCategoryInterface storeThemeCategoryInterface = ((StoreThemeCategoryInterface)(Object)(this.getCategoryInterface()));
        ThemeValidation[] themeValidationArray = ((ThemeValidation[])(Object)(storeThemeCategoryInterface.getThemes().toArray()));
        Arrays.sort(themeValidationArray, new ThemeComparator());
        int32 size = ((int32)themeValidationArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            ThemeValidation themeValidation = ((ThemeValidation)(Object)(themeValidationArray[index]));
            node.appendChild(themeValidation.toXmlNode(document));
        }
        return node;
        }
    }
}

