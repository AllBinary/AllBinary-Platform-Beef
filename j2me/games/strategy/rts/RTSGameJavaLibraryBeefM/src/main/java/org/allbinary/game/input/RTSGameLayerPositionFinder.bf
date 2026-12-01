// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2003 AllBinary 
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

    public class RTSGameLayerPositionFinder : LayerPositionFinderInterface
    {
        public static RTSGameLayerPositionFinder instance;

        static this()
        {
            RTSGameLayerPositionFinder.instance = new RTSGameLayerPositionFinder();
        }
    

        public static RTSGameLayerPositionFinder getInstance()
        {
        return RTSGameLayerPositionFinder.instance;
        }
    

        public this()
        {
        }
    

        public virtual AllBinaryLayer getLayerInterface(GeographicMapCellPosition geographicMapCellPosition)
        {
        return DropCellPositionHistory.getInstance().getLayerInterface(geographicMapCellPosition);
        }
    }
}

