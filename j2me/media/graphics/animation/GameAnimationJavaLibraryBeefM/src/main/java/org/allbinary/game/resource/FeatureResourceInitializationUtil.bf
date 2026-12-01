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

    public class FeatureResourceInitializationUtil
    {
        public LogUtil logUtil;
        public static FeatureResourceInitializationUtil instance;

        static this()
        {
            FeatureResourceInitializationUtil.instance = new FeatureResourceInitializationUtil();
        }

        public this()
        {
            this.jfields_FeatureResourceInitializationUtil();
        }

        public void jfields_FeatureResourceInitializationUtil()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static FeatureResourceInitializationUtil getInstance()
        {
        return FeatureResourceInitializationUtil.instance;
        }
    

        public virtual void init(int32 level)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(commonStrings.START, this, commonStrings.INIT);
        FeaturedResourceFactory featuredResourceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance();
        featuredResourceFactory.init(level);
        FeaturedResourceRelativeRelationshipFactory.getInstance().init(level);
        }
    }
}

