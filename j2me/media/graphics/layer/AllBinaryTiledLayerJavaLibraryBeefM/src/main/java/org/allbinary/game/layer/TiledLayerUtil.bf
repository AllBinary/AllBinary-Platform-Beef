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

    public class TiledLayerUtil
    {
        public static TiledLayerUtil instance;

        static this()
        {
            TiledLayerUtil.instance = new TiledLayerUtil();
        }

        public this()
        {
        }
    

        public static TiledLayerUtil getInstance()
        {
        return TiledLayerUtil.instance;
        }
    

        public virtual int32 keepOnBorderdMapX(AllBinaryTiledLayer terrainTiledLayer, int32 x, int32 width, int32 mapBorderBufferWidth)
        {
        int32 newX = x;
        int32 maxRight = (terrainTiledLayer.getWidth() - width) - mapBorderBufferWidth;
        if ((x + width) > maxRight)
        {
            newX = maxRight;
        }
        if (x < mapBorderBufferWidth)
        {
            newX = mapBorderBufferWidth;
        }
        return newX;
        }
    

        public virtual int32 keepOnBorderdMapY(AllBinaryTiledLayer terrainTiledLayer, int32 y, int32 height, int32 mapBorderBufferHeight)
        {
        int32 newY = y;
        int32 maxBottom = (terrainTiledLayer.getHeight() - height) - mapBorderBufferHeight;
        if ((y + height) > maxBottom)
        {
            newY = maxBottom;
        }
        if (y < mapBorderBufferHeight)
        {
            newY = mapBorderBufferHeight;
        }
        return newY;
        }
    

        public virtual int32 keepOnMapX(AllBinaryTiledLayer terrainTiledLayer, int32 x, int32 width)
        {
        int32 newX = x;
        int32 maxRight = terrainTiledLayer.getWidth() - width;
        if (x >= maxRight)
        {
            newX = maxRight;
        }
        if (x < 0)
        {
            newX = 0;
        }
        return newX;
        }
    

        public virtual int32 keepOnMapY(AllBinaryTiledLayer terrainTiledLayer, int32 y, int32 height)
        {
        int32 newY = y;
        int32 maxBottom = terrainTiledLayer.getHeight() - height;
        if (y >= maxBottom)
        {
            newY = maxBottom;
        }
        if (y < 0)
        {
            newY = 0;
        }
        return newY;
        }
    }
}

