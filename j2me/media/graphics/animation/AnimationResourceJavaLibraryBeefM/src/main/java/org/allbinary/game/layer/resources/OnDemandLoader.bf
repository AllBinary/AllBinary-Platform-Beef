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

    public class OnDemandLoader
    {
        public OnDemandResourcesFactory onDemandResourcesFactory;
        public GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory;
        public BaseResourceAnimationInterfaceFactoryInterfaceFactory resourceAnimationInterfaceFactoryInterfaceFactory;
    

        public this(OnDemandResourcesFactory onDemandResourcesFactory, GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory, BaseResourceAnimationInterfaceFactoryInterfaceFactory resourceAnimationInterfaceFactoryInterfaceFactory)
        {
        this.onDemandResourcesFactory = onDemandResourcesFactory;
        this.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory = gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory;
        this.resourceAnimationInterfaceFactoryInterfaceFactory = resourceAnimationInterfaceFactoryInterfaceFactory;
        }
    

        public virtual void init(ImageCache imageCache, int32 level, String loadingString)
        {
        ResourceLoadingLevelFactory resourceLoadingLevelFactory = ResourceLoadingLevelFactory.getInstance();
        if (Features.getInstance().isFeature(MainFeatureFactory.getInstance().LOAD_ALL))
        {
            if (this.resourceAnimationInterfaceFactoryInterfaceFactory.isInitialized())
            {
                return;
            }
            this.initAll(imageCache, loadingString);
        }
        else if (level != resourceLoadingLevelFactory.LOAD_ALL.getLevel())
        {
            LayerPlacementInterfaceBasicArrayListFactoryInterface layerPlacementInterfaceBasicArrayListFactoryInterface = this.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory.getInstance(level);
            this.initLevel(layerPlacementInterfaceBasicArrayListFactoryInterface, imageCache, level, loadingString);
        }
        }
    

        public void initAll(ImageCache imageCache, String loadingString)
        {
        int32 index = 0;
        int32 portion = 120;
        OnDemandResources onDemandResources = null;
        for (int32 onDemandIndex = this.onDemandResourcesFactory.size(); (--onDemandIndex) >= 0; )
        {
            onDemandResources = this.onDemandResourcesFactory.remove(onDemandIndex);
            if (!JR.same(onDemandResources, OnDemandResources.NULL_ON_DEMAND_RESOURCES))
            {
                index = onDemandResources.initAt(imageCache, this.resourceAnimationInterfaceFactoryInterfaceFactory, portion, loadingString, index);
            }
        }
        }
    

        public void initLevel(LayerPlacementInterfaceBasicArrayListFactoryInterface layerPlacementInterfaceBasicArrayListFactoryInterface, ImageCache imageCache, int32 level, String loadingString)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        int32 portion = 120;
        int32 index = 0;
        int32[] onDemandArray = layerPlacementInterfaceBasicArrayListFactoryInterface.getOnDemandResources();
        PreLogUtil.put(JR.toString(new StringMaker().append_(commonStrings.START).appendint(((int32)onDemandArray.Count))), this, "initLevel");
        OnDemandResources onDemandResources = null;
        for (int32 onDemandIndex = ((int32)onDemandArray.Count); (--onDemandIndex) >= 0; )
        {
            onDemandResources = this.onDemandResourcesFactory.remove(onDemandArray[onDemandIndex]);
            if (!JR.same(onDemandResources, OnDemandResources.NULL_ON_DEMAND_RESOURCES))
            {
                index = onDemandResources.initAt(imageCache, this.resourceAnimationInterfaceFactoryInterfaceFactory, portion, loadingString, index);
            }
        }
        }
    }
}

