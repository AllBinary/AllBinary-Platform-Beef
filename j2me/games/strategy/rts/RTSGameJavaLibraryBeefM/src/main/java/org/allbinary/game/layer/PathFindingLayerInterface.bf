// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public interface PathFindingLayerInterface : WaypointLayerInterface, GameKeyEventSourceInterface, GroupInterfaceCompositeInterface, DestroyableInterface
    {
        BasicArrayList getEndGeographicMapCellPositionList();
        bool shouldHandleStartSameAsEnd();
        GeographicMapCellPositionAreaBase getGeographicMapCellPositionArea();
        SelectionHudPaintable getHudPaintable();
        void handleCost(PathFindingLayerInterface ownerLayer);
        PathFindingLayerInterface getParentLayer();
        RTSLayer2LogHelper getRTSLayer2LogHelper();
        void setTarget(PathFindingLayerInterface targetGameLayer);
    }
}

