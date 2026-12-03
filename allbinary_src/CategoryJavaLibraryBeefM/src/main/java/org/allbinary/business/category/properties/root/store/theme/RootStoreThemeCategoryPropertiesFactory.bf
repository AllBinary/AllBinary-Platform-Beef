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

    public class RootStoreThemeCategoryPropertiesFactory : CategoryPropertiesFactoryInterface
    {
        public LogUtil logUtil;
        public CategoryPropertiesInterface categoryPropertiesInterface;

        public void jfields_RootStoreThemeCategoryPropertiesFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface)
        {
            this.jfields_RootStoreThemeCategoryPropertiesFactory();
        this.categoryPropertiesInterface = ((CategoryPropertiesInterface)(Object)(new RootStoreThemeCategoryProperties(transformInfoInterface)));
        }
    

        public this(TransformInfoInterface transformInfoInterface, AbPath abPath)
        {
            this.jfields_RootStoreThemeCategoryPropertiesFactory();
        this.categoryPropertiesInterface = ((CategoryPropertiesInterface)(Object)(new RootStoreThemeCategoryProperties(transformInfoInterface, abPath)));
        }
    

        public this(TransformInfoInterface transformInfoInterface, Node node)
        {
            this.jfields_RootStoreThemeCategoryPropertiesFactory();
        this.categoryPropertiesInterface = ((CategoryPropertiesInterface)(Object)(new RootStoreThemeCategoryProperties(transformInfoInterface, node)));
        }
    

        public this(TransformInfoInterface transformInfoInterface, HashMap categoryPropertiesHashMap)
        {
            this.jfields_RootStoreThemeCategoryPropertiesFactory();
        this.categoryPropertiesInterface = ((CategoryPropertiesInterface)(Object)(new RootStoreThemeCategoryProperties(transformInfoInterface, categoryPropertiesHashMap)));
        }
    

        public virtual CategoryPropertiesInterface getInstance()
        {
        {
            return ((CategoryPropertiesInterface)(Object)(this.categoryPropertiesInterface));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR))
            {
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            return null;
        }
        }
    }
}

