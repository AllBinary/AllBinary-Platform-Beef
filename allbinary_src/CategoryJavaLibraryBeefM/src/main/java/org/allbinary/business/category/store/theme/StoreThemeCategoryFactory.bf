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

    public class StoreThemeCategoryFactory : CategoryFactoryInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public TransformInfoInterface transformInfoInterface;

        public void jfields_StoreThemeCategoryFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface)
        {
            this.jfields_StoreThemeCategoryFactory();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY))
        {
            this.logUtil.putF(this.commonStrings.START, this, "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)");
        }
        this.transformInfoInterface = transformInfoInterface;
        }
    

        public virtual CategoryInterface getRootInstance()
        {
        {
            CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface = ((CategoryPropertiesFactoryInterface)(Object)(new RootStoreThemeCategoryPropertiesFactory(this.transformInfoInterface)));
            return ((CategoryInterface)(Object)(new StoreThemeCategory(this.transformInfoInterface, categoryPropertiesFactoryInterface, 0)));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getRootInstance()", e);
            }
            return null;
        }
        }
    

        public virtual CategoryInterface getRootInstance(AbPath categoryAbPath)
        {
        {
            int32 level = CategoryUtil.getPathLevel(categoryAbPath);
            CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface = ((CategoryPropertiesFactoryInterface)(Object)(new RootStoreThemeCategoryPropertiesFactory(this.transformInfoInterface, categoryAbPath)));
            return ((CategoryInterface)(Object)(new StoreThemeCategory(this.transformInfoInterface, categoryPropertiesFactoryInterface, level)));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getRootInstance(String)", e);
            }
            return null;
        }
        }
    

        public virtual CategoryInterface getRootInstanceFromNode(Node node)
        {
        {
            CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface = ((CategoryPropertiesFactoryInterface)(Object)(new RootStoreThemeCategoryPropertiesFactory(this.transformInfoInterface, node)));
            AbPath categoryPath = new AbPath(CategoryUtil.getNameFromNode(node), StringUtil.getInstance().EMPTY_STRING);
            int32 level = CategoryUtil.getPathLevel(categoryPath);
            return ((CategoryInterface)(Object)(new StoreThemeCategory(this.transformInfoInterface, node, categoryPropertiesFactoryInterface, level)));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getRootInstance(node)", e);
            }
            return null;
        }
        }
    

        public virtual CategoryInterface getInstance(String categoryPath, int32 level)
        {
        {
            CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface = ((CategoryPropertiesFactoryInterface)(Object)(new CategoryPropertiesFactory(categoryPath)));
            return ((CategoryInterface)(Object)(new StoreThemeCategory(this.transformInfoInterface, categoryPropertiesFactoryInterface, level)));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getInstance(String, int)", e);
            }
            return null;
        }
        }
    

        public virtual CategoryInterface getInstance(CategoryInterface rootCategoryInterface, CategoryInterface parentCategoryInterface, String categoryPath)
        {
        {
            CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface = ((CategoryPropertiesFactoryInterface)(Object)(new CategoryPropertiesFactory(categoryPath)));
            return ((CategoryInterface)(Object)(new StoreThemeCategory(this.transformInfoInterface, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getInstance(CategoryInterface, CategoryInterface , String, int)", e);
            }
            return null;
        }
        }
    

        public virtual CategoryInterface getInstance(Node node, int32 level)
        {
        {
            CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface = ((CategoryPropertiesFactoryInterface)(Object)(new CategoryPropertiesFactory(node)));
            return ((CategoryInterface)(Object)(new StoreThemeCategory(this.transformInfoInterface, categoryPropertiesFactoryInterface, level)));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getInstance(Node, int)", e);
            }
            return null;
        }
        }
    

        public virtual CategoryInterface getInstance(CategoryInterface rootCategoryInterface, CategoryInterface parentCategoryInterface, Node node)
        {
        {
            CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface = ((CategoryPropertiesFactoryInterface)(Object)(new CategoryPropertiesFactory(node)));
            return ((CategoryInterface)(Object)(new StoreThemeCategory(this.transformInfoInterface, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getInstance(CategoryInterface, CategoryInterface, Node, int)", e);
            }
            return null;
        }
        }
    

        public virtual CategoryInterface getInstance(HashMap categoryPropertiesHashMap, int32 level)
        {
        {
            CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface = ((CategoryPropertiesFactoryInterface)(Object)(new CategoryPropertiesFactory(categoryPropertiesHashMap)));
            return ((CategoryInterface)(Object)(new StoreThemeCategory(this.transformInfoInterface, categoryPropertiesFactoryInterface, level)));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getInstance(HashMap)", e);
            }
            return null;
        }
        }
    

        public virtual CategoryInterface getInstance(CategoryInterface rootCategoryInterface, CategoryInterface parentCategoryInterface, HashMap categoryPropertiesHashMap)
        {
        {
            CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface = ((CategoryPropertiesFactoryInterface)(Object)(new CategoryPropertiesFactory(categoryPropertiesHashMap)));
            return ((CategoryInterface)(Object)(new StoreThemeCategory(this.transformInfoInterface, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getInstance(CategoryInterface, CategoryInterface, HashMap)", e);
            }
            return null;
        }
        }
    }
}

