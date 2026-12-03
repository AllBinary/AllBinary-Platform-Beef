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

    public class CategoryPropertiesView : DomNodeInterface
    {
        public CategoryPropertiesInterface categoryPropertiesInterface;
    

        public this(CategoryPropertiesInterface categoryPropertiesInterface)
        {
        this.categoryPropertiesInterface = categoryPropertiesInterface;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        Node categoryNode = document.createElement(CategoryData.getInstance().NAME);
        Element newCategoryNode = ((Element)(Object)(categoryNode));
        newCategoryNode.setAttribute(CategoryData.getInstance().LABEL, this.categoryPropertiesInterface.getValue());
        return categoryNode;
        }
    }
}

