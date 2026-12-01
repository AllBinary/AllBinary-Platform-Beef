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

    public interface WaypointLayerInterface
    {
        void init(GeographicMapCellHistory geographicMapCellHistory, BasicArrayList geographicMapCellPositionBasicArrayList);
        BasicArrayList getMoveOutOfBuildAreaPath(GeographicMapCellPosition geographicMapCellPosition);
        void setClosestGeographicMapCellHistory(BasicArrayList pathsList);
        void teleportTo(GeographicMapCellPosition geographicMapCellPosition);
        void setLoad(int32 resource);
        BasicArrayList getSurroundingGeographicMapCellPositionList();
        bool isSelected();
        bool shouldAddWaypointFromBuilding();
        bool isShowMoreCaptionStates();
        void trackTo(String reason);
        void trackToDXY(int32 dx, int32 dy);
        bool buildingChase(AllBinaryLayer allbinaryLayer, GeographicMapCellPosition cellPosition);
        TrackingEvent getTrackingEvent();
        void allStop();
        bool isWaypointListEmptyOrOnlyTargets();
        GeographicMapCellPosition getCurrentGeographicMapCellPosition();
        GeographicMapCellPosition getTopLeftGeographicMapCellPosition();
        CaptionAnimationHelperBase getCaptionAnimationHelper();
        WaypointBehaviorBase getWaypointBehavior();
        WaypointLogHelper getWaypointLogHelper();
        Waypoint2LogHelper getWaypoint2LogHelper();
        WaypointRunnableLogHelper getWaypointRunnableLogHelper();
    }
}

