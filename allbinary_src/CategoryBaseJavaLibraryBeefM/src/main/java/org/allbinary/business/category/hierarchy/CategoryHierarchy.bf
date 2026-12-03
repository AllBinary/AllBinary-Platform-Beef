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

    public class CategoryHierarchy : CategoryHierarchyInterface
    {
        public CategoryInterface rootCategoryInterface;
        public CategoryInterface parentCategoryInterface;
        public int32 level;
    

        public this(CategoryInterface rootCategoryInterface, CategoryInterface parentCategoryInterface)
        {
        this.level = 0;
        this.setRoot(rootCategoryInterface);
        this.setParent(parentCategoryInterface);
        }
    

        public this(CategoryInterface rootCategoryInterface, CategoryInterface parentCategoryInterface, int32 level)
        {
        this.level = level;
        this.setRoot(rootCategoryInterface);
        this.setParent(parentCategoryInterface);
        }
    

        public this(CategoryInterface rootCategoryInterface, CategoryInterface parentCategoryInterface, HashMap categoryPropertiesHashMap)
        {
        String levelString = StringUtil.getInstance().getNonNull(((String)(Object)(categoryPropertiesHashMap.get(CategoryData.getInstance().LEVEL))));
        this.level = JInteger.valueOf(levelString).intValue();
        this.setRoot(rootCategoryInterface);
        this.setParent(parentCategoryInterface);
        }
    

        public virtual int32 getLevel()
        {
        return this.level;
        }
    

        public virtual String getLevelString()
        {
        return JInteger.toString(this.level);
        }
    

        public virtual void setLevel(int32 level)
        {
        this.level = level;
        }
    

        public virtual void setParent(CategoryInterface categoryInterface)
        {
        this.parentCategoryInterface = categoryInterface;
        }
    

        public virtual void setRoot(CategoryInterface categoryInterface)
        {
        this.rootCategoryInterface = categoryInterface;
        }
    

        public virtual CategoryInterface getRoot()
        {
        return this.rootCategoryInterface;
        }
    

        public virtual CategoryInterface getParent()
        {
        return this.parentCategoryInterface;
        }
    }
}

