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

    public class ResourceLoadingLevelFactory
    {
        public ResourceLoadingLevel LOAD_EARLY;
        public ResourceLoadingLevel LOAD_TOUCH;
        public ResourceLoadingLevel LOAD_GAME;
        public ResourceLoadingLevel LEVEL;
        public ResourceLoadingLevel MAX_LEVEL;
        public ResourceLoadingLevel LOAD_ALL;
        public ResourceLoadingLevel[] RESOURCE_LOADING_LEVEL_ARRAY;
        public static ResourceLoadingLevelFactory instance;

        static this()
        {
            ResourceLoadingLevelFactory.instance = new ResourceLoadingLevelFactory();
        }

        public this()
        {
            this.jfields_ResourceLoadingLevelFactory();
        }

        public void jfields_ResourceLoadingLevelFactory()
        {
            this.LOAD_EARLY = new ResourceLoadingLevel("Load Early", JInteger.MAX_VALUE);
            this.LOAD_TOUCH = new ResourceLoadingLevel("Load Touch", JInteger.MAX_VALUE - 1);
            this.LOAD_GAME = new ResourceLoadingLevel("Load Game", JInteger.MAX_VALUE - 2);
            this.LEVEL = new ResourceLoadingLevel("Level", JInteger.MAX_VALUE - 99);
            this.MAX_LEVEL = new ResourceLoadingLevel("Max Level", JInteger.MAX_VALUE - 100);
            this.LOAD_ALL = new ResourceLoadingLevel("Load All", -1);
            this.RESOURCE_LOADING_LEVEL_ARRAY = new ResourceLoadingLevel[] (this.LOAD_ALL, this.MAX_LEVEL, this.LEVEL, this.LOAD_GAME, this.LOAD_TOUCH, this.LOAD_EARLY);
        }
    

        public static ResourceLoadingLevelFactory getInstance()
        {
        return ResourceLoadingLevelFactory.instance;
        }
    

        public virtual String getLevelString(int32 level)
        {
        for (int32 index = 0; index < ((int32)this.RESOURCE_LOADING_LEVEL_ARRAY.Count); index++)
        {
            if (level == this.RESOURCE_LOADING_LEVEL_ARRAY[index].getLevel())
            {
                return this.RESOURCE_LOADING_LEVEL_ARRAY[index].getName();
            }
        }
        return JInteger.toString(level);
        }
    }
}

