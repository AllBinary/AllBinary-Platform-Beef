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

    public class Waypoint2LogHelper
    {
        public static Waypoint2LogHelper instance;

        static this()
        {
            Waypoint2LogHelper.instance = new Waypoint2LogHelper();
        }

        public this()
        {
        }
    

        public static Waypoint2LogHelper getInstance()
        {
        return Waypoint2LogHelper.instance;
        }
    

        public virtual void initRange(PathFindingLayerInterface associatedAdvancedRTSGameLayer, int32 closeRange, int32 sensorRange)
        {
        }
    

        public virtual void processPossibleTarget(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2, PathFindingLayerInterface layerInterface, int32 anotherTargetDistance, bool isShorterThanCurrentTargetDistance, bool isCurrentTargetDestroyed)
        {
        }
    

        public virtual void processSetTarget(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2, PathFindingLayerInterface layerInterface, int32 anotherTargetDistance)
        {
        }
    

        public virtual void processPossibleTargetCloser(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2, PathFindingLayerInterface layerInterface, int32 anotherTargetDistance)
        {
        }
    

        public virtual void setTarget(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2, PathFindingLayerInterface layerInterface, int32 anotherTargetDistance)
        {
        }
    

        public virtual void setTargetPath(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        }
    

        public virtual void setTargetPathIgnoreNewPath(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2)
        {
        }
    

        public virtual void processWaypoint(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2, PathFindingLayerInterface targetLayer, int32 size)
        {
        }
    

        public virtual void processWaypointTracked(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2)
        {
        }
    

        public virtual void processWaypointTrackedVisit(PathFindingLayerInterface associatedAdvancedRTSGameLayer, GeographicMapCellPosition geographicMapCellPosition)
        {
        }
    

        public virtual void processWaypointTrackedWithoutProgress(PathFindingLayerInterface associatedAdvancedRTSGameLayer, String reason)
        {
        }
    

        public virtual void wander(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        }
    

        public virtual void targetDestroyed(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        }
    

        public virtual void processTargeting(PathFindingLayerInterface associatedAdvancedRTSGameLayer, int32 dx, int32 dy)
        {
        }
    

        public virtual void processTargetingNonWayPoint(PathFindingLayerInterface associatedAdvancedRTSGameLayer, int32 dx, int32 dy)
        {
        }
    

        public virtual void removeWaypoint(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2, PathFindingLayerInterface waypointLayer, String reason)
        {
        }
    

        public virtual void removeWaypointList(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2, BasicArrayList list)
        {
        }
    

        public virtual void removeWaypointClear(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        }
    

        public virtual void clearTarget(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        }
    

        public virtual void addWaypointFromUser(PathFindingLayerInterface associatedAdvancedRTSGameLayer, PathFindingLayerInterface advancedRTSGameLayer)
        {
        }
    

        public virtual void targetMovedSoRetarget(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        }
    }
}

