// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2006 AllBinary 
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

    public class UnitItemArrayFactory : ItemArraySingletonFactoryInterface
    {
        public CommonSeps commonSeps;
        public BasicColor basicColor;
        public BasicGameResources[] resources;
        public static ABCustomItem[] ITEMS;

        static this()
        {
            UnitItemArrayFactory.ITEMS = CustomItemUtil.getInstance().CUSTOM_ITEM_ARRAY;
        }

        public void jfields_UnitItemArrayFactory()
        {
            this.commonSeps = CommonSeps.getInstance();
            this.basicColor = BasicColorFactory.getInstance().WHITE;
        }
    

        public this(BasicGameResources[] resources)
        {
            this.jfields_UnitItemArrayFactory();
        this.resources = resources;
        }
    

        public virtual ABCustomItem createFlagItem(FlagGameResources flagResources, LayerInterfaceFactoryInterface layerInterfaceFactoryInterface)
        {
        String name = flagResources.NAME;
        int32 index = JString.indexOf(name, this.commonSeps.SPACE);
        if (index >= 0)
        {
            name = JString.substring(name, index);
        }
        return this.createNamedFlagItem(flagResources, name, layerInterfaceFactoryInterface);
        }
    

        public virtual ABCustomItem createNamedFlagItem(FlagGameResources flagResources, String name, LayerInterfaceFactoryInterface layerInterfaceFactoryInterface)
        {
        ImageCache IMAGE_CACHE = GameFeatureImageCacheFactory.getInstance();
        Image image = IMAGE_CACHE.getWithKey(flagResources.RESOURCE_ICON);
        ABCustomItem item = new LayerInterfaceFactoryImageItem(name, image, LcduiImageItem.LAYOUT_DEFAULT, flagResources.NAME, this.basicColor, new Animation[] (new RTSLayerTextAnimation(RTSGameStrings.getInstance().DRAGGABLE, image)), layerInterfaceFactoryInterface);
        return item;
        }
    

        public virtual ABCustomItem[] getItems()
        {
        return UnitItemArrayFactory.ITEMS;
        }
    

        public virtual BasicGameResources[] getResources()
        {
        return this.resources;
        }
    

        public virtual int32 indexOf(BasicGameResources basicGameResources)
        {
        for (int32 index = ((int32)this.resources.Count) - 1; index >= 0; index--)
        {
            if (JR.same(this.resources[index], basicGameResources))
            {
                return index;
            }
        }
        return -1;
        }
    }
}

