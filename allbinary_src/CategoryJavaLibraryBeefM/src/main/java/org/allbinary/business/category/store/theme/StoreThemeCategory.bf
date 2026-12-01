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

    public class StoreThemeCategory : Category, StoreThemeCategoryInterface
    {
        public TransformInfoInterface transformInfoInterface;
        public BasicArrayList themeVector;
    

        public this(TransformInfoInterface transformInfoInterface, CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface, int32 level) : base(categoryPropertiesFactoryInterface, level)
        {
        
        this.transformInfoInterface = transformInfoInterface;
        this.themeVector = new BasicArrayListD();
        }
    

        public this(TransformInfoInterface transformInfoInterface, CategoryInterface rootCategoryInterface, CategoryInterface parentCategoryInterface, CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface) : base(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)
        {
        
        this.transformInfoInterface = transformInfoInterface;
        this.themeVector = new BasicArrayListD();
        }
    

        public this(TransformInfoInterface transformInfoInterface, Node node, CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface, int32 level) : base(categoryPropertiesFactoryInterface, level)
        {
        
        this.transformInfoInterface = transformInfoInterface;
        this.themeVector = new BasicArrayListD();
        this.addThemes(node);
        }
    

        public this(TransformInfoInterface transformInfoInterface, Node node, CategoryInterface rootCategoryInterface, CategoryInterface parentCategoryInterface, CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface) : base(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)
        {
        
        this.transformInfoInterface = transformInfoInterface;
        this.themeVector = new BasicArrayListD();
        this.addThemes(node);
        }
    

        public virtual TransformInfoInterface getTransformInfoInterface()
        {
        return this.transformInfoInterface;
        }
    

        public virtual void addThemes(Node node)
        {
        Node themesNode = DomSearchHelper.getNode(ThemesData.getInstance().NAME, node.getChildNodes());
        NodeList nodeList = themesNode.getChildNodes();
        for (int32 index = 0; index < nodeList.getLength(); index++)
        {
            Node themeNode = nodeList.item(index);
            if (themeNode.getNodeName().compareTo(ThemeData.getInstance().NAME) == 0)
            {
                this.themeVector.add(new ThemeValidation(this, themeNode));
            }
        }
        }
    

        public virtual void addTheme(ThemeValidation themeValidation)
        {
        this.themeVector.add(themeValidation);
        }
    

        public virtual BasicArrayList getThemes()
        {
        return this.themeVector;
        }
    

        public override Object isValid()
        {
        if (!(base.isValid().booleanValue()))
        {
            return false;
        }
        return true;
        }
    

        public override HashMap toHashMap()
        {
        HashMap categoryHashMap = base.toHashMap();
        categoryHashMap.put(ThemesData.getInstance().NAME, this.themeVector);
        return categoryHashMap;
        }
    

        public override BasicArrayList toVector()
        {
        BasicArrayList categoryVector = base.toVector();
        return categoryVector;
        }
    }
}

