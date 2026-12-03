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

    public class StoreThemeCategoriesView : DomNodeInterface
    {
        public StoreThemeCategoryInterface categoryInterface;
    

        public this(StoreThemeCategoryInterface categoryInterface)
        {
        this.categoryInterface = categoryInterface;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        Node node = new StoreThemeCategoryView(this.categoryInterface).toXmlNode(document);
        Object[] childArray = this.categoryInterface.getChildNodes().toArray();
        int32 size = ((int32)childArray.Count);
        for (int32 i = 0; i < size; i++)
        {
            CategoryInterface childCategoryInterface = ((CategoryInterface)(Object)(childArray[i]));
            Node childCategoryNode = new StoreThemeCategoriesView(((StoreThemeCategoryInterface)(Object)(childCategoryInterface))).toXmlNode(document);
            node.appendChild(childCategoryNode);
        }
        return node;
        }
    }
}

