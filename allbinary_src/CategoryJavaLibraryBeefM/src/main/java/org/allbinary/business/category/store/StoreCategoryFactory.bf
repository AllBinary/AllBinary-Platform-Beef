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

    public class StoreCategoryFactory : CategoryAbstractFactory, CategoryFactoryInterface
    {
        public LogUtil logUtil;
        public TransformInfoInterface transformInfoInterface;

        public void jfields_StoreCategoryFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface)
        {
            this.jfields_StoreCategoryFactory();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY))
        {
            this.logUtil.putF(this.commonStrings.START, this, "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)");
        }
        this.transformInfoInterface = transformInfoInterface;
        }
    

        public override CategoryInterface getRootInstance()
        {
        {
            CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface = ((CategoryPropertiesFactoryInterface)(Object)(new RootStoreCategoryPropertiesFactory(this.transformInfoInterface)));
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
    

        public override CategoryInterface getRootInstance(AbPath categoryPath)
        {
        {
            int32 level = CategoryUtil.getPathLevel(categoryPath);
            CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface = ((CategoryPropertiesFactoryInterface)(Object)(new RootStoreCategoryPropertiesFactory(this.transformInfoInterface, categoryPath)));
            return ((CategoryInterface)(Object)(new Category(categoryPropertiesFactoryInterface, level)));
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
    

        public override CategoryInterface getRootInstanceFromNode(Node node)
        {
        {
            CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface = ((CategoryPropertiesFactoryInterface)(Object)(new RootStoreCategoryPropertiesFactory(this.transformInfoInterface, node)));
            AbPath categoryPath = new AbPath(CategoryUtil.getNameFromNode(node), StringUtil.getInstance().EMPTY_STRING);
            int32 level = CategoryUtil.getPathLevel(categoryPath);
            return ((CategoryInterface)(Object)(new Category(categoryPropertiesFactoryInterface, level)));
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
    }
}

