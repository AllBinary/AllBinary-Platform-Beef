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

    public class CategoryAbstractFactory : CategoryFactoryInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;

        public void jfields_CategoryAbstractFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_CategoryAbstractFactory();
        }
    

        public virtual CategoryInterface getRootInstance()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual CategoryInterface getRootInstance(AbPath categoryAbPath)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual CategoryInterface getRootInstanceFromNode(Node node)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual CategoryInterface getInstance(String categoryName)
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY))
            {
                this.logUtil.putF(this.commonStrings.START, this, "getInstance(String)");
            }
            CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface = ((CategoryPropertiesFactoryInterface)(Object)(new CategoryPropertiesFactory(categoryName)));
            return ((CategoryInterface)(Object)(new Category(categoryPropertiesFactoryInterface)));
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
    

        public virtual CategoryInterface getInstance(CategoryInterface rootCategoryInterface, CategoryInterface parentCategoryInterface, String categoryName)
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY))
            {
                this.logUtil.putF(this.commonStrings.START, this, "getInstance(CategoryInterface, CategoryInterface, String)");
            }
            CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface = ((CategoryPropertiesFactoryInterface)(Object)(new CategoryPropertiesFactory(categoryName)));
            return ((CategoryInterface)(Object)(new Category(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)));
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
    

        public virtual CategoryInterface getInstance(Node node)
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY))
            {
                this.logUtil.putF(this.commonStrings.START, this, "getInstance(Node)");
            }
            CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface = ((CategoryPropertiesFactoryInterface)(Object)(new CategoryPropertiesFactory(node)));
            return ((CategoryInterface)(Object)(new Category(categoryPropertiesFactoryInterface)));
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
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY))
            {
                this.logUtil.putF(this.commonStrings.START, this, "getInstance(CategoryInterface, CategoryInterface, Node)");
            }
            CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface = ((CategoryPropertiesFactoryInterface)(Object)(new CategoryPropertiesFactory(node)));
            return ((CategoryInterface)(Object)(new Category(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)));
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
    

        public virtual CategoryInterface getInstance(CategoryInterface rootCategoryInterface, CategoryInterface parentCategoryInterface, HashMap categoryPropertiesHashMap)
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY))
            {
                this.logUtil.putF(this.commonStrings.START, this, "getInstance(CategoryInterface, CategoryInterface, HashMap)");
            }
            CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface = ((CategoryPropertiesFactoryInterface)(Object)(new CategoryPropertiesFactory(categoryPropertiesHashMap)));
            return ((CategoryInterface)(Object)(new Category(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORYERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getInstance(CategoryInterface, CategoryInterface, HashMap)", e);
            }
            return null;
        }
        }
    }
}

