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

    public class BasicLayerPlacement
    {
        public LayerPlacementType layerType;
        public int32 width;
        public int32 height;
    

        public this(LayerPlacementType layerType, int32 width, int32 height)
        {
        this.layerType = layerType;
        this.width = width;
        this.height = height;
        }
    

        public virtual int32 getWidth()
        {
        return this.width;
        }
    

        public virtual int32 getHeight()
        {
        return this.height;
        }
    

        public virtual LayerPlacementType getLayerType()
        {
        return this.layerType;
        }
    

        public virtual void setLayerType(LayerPlacementType layerType)
        {
        this.layerType = layerType;
        }
    }
}

