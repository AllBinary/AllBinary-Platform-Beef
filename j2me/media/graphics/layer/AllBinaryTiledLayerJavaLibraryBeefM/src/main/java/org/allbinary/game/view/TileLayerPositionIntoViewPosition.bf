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

    public class TileLayerPositionIntoViewPosition : ViewPosition
    {
        public Layer tiledLayer;

        public void jfields_TileLayerPositionIntoViewPosition()
        {
            this.tiledLayer = NullLayer.getInstance();
        }
    

        public this() : base(0, 0, 0)
        {
            this.jfields_TileLayerPositionIntoViewPosition();
        
        }
    

        public override int32 getX()
        {
        return base.getX() - this.tiledLayer.getXP();
        }
    

        public override int32 getY()
        {
        return base.getY() - this.tiledLayer.getYP();
        }
    

        public override int32 getZ()
        {
        return base.getZ() - this.tiledLayer.getZP();
        }
    

        public virtual void setTiledLayer(AllBinaryTiledLayer tiledLayer)
        {
        this.tiledLayer = tiledLayer;
        }
    }
}

