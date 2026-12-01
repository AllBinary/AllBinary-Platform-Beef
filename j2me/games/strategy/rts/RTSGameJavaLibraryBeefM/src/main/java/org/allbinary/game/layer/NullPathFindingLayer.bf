// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

    public class NullPathFindingLayer : PathFindingLayerInterface
    {
        public static NullPathFindingLayer NULL_PATH_FINDING_LAYER;

        static this()
        {
            NullPathFindingLayer.NULL_PATH_FINDING_LAYER = new NullPathFindingLayer();
        }

        public this()
        {
        }
    

        public virtual String getName()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual BasicArrayList getEndGeographicMapCellPositionList()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual bool shouldHandleStartSameAsEnd()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual GeographicMapCellPositionAreaBase getGeographicMapCellPositionArea()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual SelectionHudPaintable getHudPaintable()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void handleCost(PathFindingLayerInterface ownerLayer)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual PathFindingLayerInterface getParentLayer()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual RTSLayer2LogHelper getRTSLayer2LogHelper()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void setTarget(PathFindingLayerInterface targetGameLayer)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual void init(GeographicMapCellHistory geographicMapCellHistory, BasicArrayList geographicMapCellPositionBasicArrayList)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual BasicArrayList getMoveOutOfBuildAreaPath(GeographicMapCellPosition geographicMapCellPosition)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void setClosestGeographicMapCellHistory(BasicArrayList pathsList)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual void teleportTo(GeographicMapCellPosition geographicMapCellPosition)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual void setLoad(int32 resource)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual BasicArrayList getSurroundingGeographicMapCellPositionList()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual bool isSelected()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual bool shouldAddWaypointFromBuilding()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual bool isShowMoreCaptionStates()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void trackTo(String reason)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual void trackToDXY(int32 dx, int32 dy)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual bool buildingChase(AllBinaryLayer allbinaryLayer, GeographicMapCellPosition cellPosition)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual TrackingEvent getTrackingEvent()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void allStop()
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual bool isWaypointListEmptyOrOnlyTargets()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual GeographicMapCellPosition getCurrentGeographicMapCellPosition()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual GeographicMapCellPosition getTopLeftGeographicMapCellPosition()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual CaptionAnimationHelperBase getCaptionAnimationHelper()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual WaypointBehaviorBase getWaypointBehavior()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual WaypointLogHelper getWaypointLogHelper()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual Waypoint2LogHelper getWaypoint2LogHelper()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual WaypointRunnableLogHelper getWaypointRunnableLogHelper()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual Group[] getGroupInterface()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual bool isDestroyed()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual int32 getSourceId()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    }
}

