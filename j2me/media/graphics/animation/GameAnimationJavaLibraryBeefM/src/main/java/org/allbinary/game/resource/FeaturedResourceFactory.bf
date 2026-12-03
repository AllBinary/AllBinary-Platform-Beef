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

    public class FeaturedResourceFactory
    {
        public LogUtil logUtil;
        public BasicArrayList list;
        public CommonStrings commonStrings;
        public String ANIMATION_FEATURES;
        public String IMAGE_LABEL;
        public String IMAGE_GRAPHICS_ARRAY;
        public String IMAGE_GRAPHICS_ROTATION;
        public String SPRITE_QUARTER;
        public String SPRITE_FULL;
        public String IS_LOADING_LEVEL_LABEL;
        public String IS_FEATURE;
        public String GAME_FEATURE_CONTROLLED;

        public void jfields_FeaturedResourceFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.list = new BasicArrayListD();
            this.commonStrings = CommonStrings.getInstance();
            this.ANIMATION_FEATURES = "Animation Features: Vector: ";
            this.IMAGE_LABEL = " Image: ";
            this.IMAGE_GRAPHICS_ARRAY = "Image Array: ";
            this.IMAGE_GRAPHICS_ROTATION = "Image Rotate: ";
            this.SPRITE_QUARTER = " Sprite Quarter: ";
            this.SPRITE_FULL = " Sprite Full: ";
            this.IS_LOADING_LEVEL_LABEL = " isLoadingLevel ";
            this.IS_FEATURE = " isFeature: ";
            this.GAME_FEATURE_CONTROLLED = "GameFeatureControlledInterface: ";
        }
    

        public this()
        {
            this.jfields_FeaturedResourceFactory();
        }
    

        public virtual void init(int32 level)
        {
        int32 size = this.list.size();
        for (int32 index = 0; index < size; index++)
        {
            GameFeatureControlledInterface featureInterface = ((GameFeatureControlledInterface)(Object)(this.list.objectArray[index]));
            bool isLoadingLevel = featureInterface.isLoadingLevel(level);
            bool isFeature = featureInterface.isFeature();
            this.logUtil.putF(JR.toString(new StringMaker().append_(this.GAME_FEATURE_CONTROLLED).append_(JR.toString(featureInterface)).append_(this.IS_LOADING_LEVEL_LABEL).append_(ResourceLoadingLevelFactory.getInstance().getLevelString(level)).append_(CommonSeps.getInstance().COLON_SEP).appendboolean(isLoadingLevel).append_(this.IS_FEATURE).appendboolean(isFeature)), this, this.commonStrings.INIT);
            if (isLoadingLevel && isFeature)
            {
                featureInterface.init(level);
            }
        }
        Features features = Features.getInstance();
        GraphicsFeatureFactory graphicsFeatureFactory = GraphicsFeatureFactory.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.ANIMATION_FEATURES);
        stringBuffer.appendboolean(features.isFeature(graphicsFeatureFactory.VECTOR_GRAPHICS));
        stringBuffer.append_(this.IMAGE_LABEL);
        stringBuffer.appendboolean(features.isFeature(graphicsFeatureFactory.IMAGE_GRAPHICS));
        this.logUtil.putF(JR.toString(stringBuffer), this, this.commonStrings.INIT);
        if (features.isFeature(graphicsFeatureFactory.IMAGE_GRAPHICS))
        {
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append_(this.IMAGE_GRAPHICS_ARRAY);
            stringBuffer.appendboolean(features.isFeature(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS));
            stringBuffer.append_(this.IMAGE_GRAPHICS_ROTATION);
            stringBuffer.appendboolean(features.isFeature(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS));
            stringBuffer.append_(this.SPRITE_QUARTER);
            stringBuffer.appendboolean(features.isFeature(graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS));
            stringBuffer.append_(this.SPRITE_FULL);
            stringBuffer.appendboolean(features.isFeature(graphicsFeatureFactory.SPRITE_FULL_GRAPHICS));
            this.logUtil.putF(JR.toString(stringBuffer), this, this.commonStrings.INIT);
        }
        }
    

        public virtual void clear()
        {
        this.list.clear();
        }
    

        public virtual void add(GameFeatureControlledInterface featureInterface)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(CommonLabels.getInstance().START_LABEL).append_(StringUtil.getInstance().toString(featureInterface))), this, this.commonStrings.ADD);
        this.list.add(featureInterface);
        }
    

        public virtual BasicArrayList getList()
        {
        return this.list;
        }
    }
}

