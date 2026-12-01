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

    public class AdvancedRTSGameLayerPositionFinder : LayerPositionFinderInterface
    {
        public static AdvancedRTSGameLayerPositionFinder instance;

        static this()
        {
            AdvancedRTSGameLayerPositionFinder.instance = new AdvancedRTSGameLayerPositionFinder();
        }
    

        public static AdvancedRTSGameLayerPositionFinder getInstance()
        {
        return AdvancedRTSGameLayerPositionFinder.instance;
        }
    

        public this()
        {
        }
    

        public virtual AllBinaryLayer getLayerInterface(GeographicMapCellPosition geographicMapCellPosition)
        {
        AllBinaryLayer layerInterface = DropCellPositionHistory.getInstance().getLayerInterface(geographicMapCellPosition);
        if (JR.same(layerInterface, AllBinaryLayer.NULL_ALLBINARY_LAYER))
        {
            layerInterface = WaypointCellPositionHistory.getInstance().getLayerInterface(geographicMapCellPosition);
        }
        return layerInterface;
        }
    }
}

