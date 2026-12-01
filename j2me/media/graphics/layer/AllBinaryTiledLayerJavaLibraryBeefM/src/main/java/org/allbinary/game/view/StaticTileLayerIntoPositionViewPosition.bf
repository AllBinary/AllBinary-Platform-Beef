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

    public class StaticTileLayerIntoPositionViewPosition : ViewPosition
    {
        public static Layer tiledLayer;
        public static AllBinaryLayer layer;

        static this()
        {
            StaticTileLayerIntoPositionViewPosition.tiledLayer = NullLayer.getInstance();
            StaticTileLayerIntoPositionViewPosition.layer = AllBinaryLayer.NULL_ALLBINARY_LAYER;
        }
    

        public this() : base(0, 0, 0)
        {
        
        }
    

        public override int32 getX()
        {
        return base.getX() - StaticTileLayerIntoPositionViewPosition.tiledLayer.getXP();
        }
    

        public override int32 getY()
        {
        return base.getY() - StaticTileLayerIntoPositionViewPosition.tiledLayer.getYP();
        }
    

        public override int32 getZ()
        {
        return base.getZ() - StaticTileLayerIntoPositionViewPosition.tiledLayer.getZP();
        }
    

        public static void setTiledLayer(AllBinaryTiledLayer tiledLayer)
        {
        StaticTileLayerIntoPositionViewPosition.tiledLayer = tiledLayer;
        }
    }
}

