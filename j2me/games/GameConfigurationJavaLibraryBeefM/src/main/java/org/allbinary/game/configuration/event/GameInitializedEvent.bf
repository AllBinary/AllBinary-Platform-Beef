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

    public class GameInitializedEvent : AllBinaryEventObject
    {
        public ResourceLoadingLevel resourceLoadingLevel;
        public int32 level;

        public void jfields_GameInitializedEvent()
        {
            this.resourceLoadingLevel = ResourceLoadingLevelFactory.getInstance().LEVEL;
        }
    

        public this(Object anyType) : base(anyType)
        {
            this.jfields_GameInitializedEvent();
        
        }
    

        public virtual void setLevel(int32 level)
        {
        this.level = level;
        this.resourceLoadingLevel = ResourceLoadingLevelFactory.getInstance().LEVEL;
        }
    

        public virtual int32 getLevel()
        {
        return this.level;
        }
    

        public virtual void setResourceLoadingLevel(ResourceLoadingLevel resourceLoadingLevel)
        {
        this.resourceLoadingLevel = resourceLoadingLevel;
        this.level = this.resourceLoadingLevel.getLevel();
        }
    

        public virtual ResourceLoadingLevel getResourceLoadingLevel()
        {
        return this.resourceLoadingLevel;
        }
    }
}

