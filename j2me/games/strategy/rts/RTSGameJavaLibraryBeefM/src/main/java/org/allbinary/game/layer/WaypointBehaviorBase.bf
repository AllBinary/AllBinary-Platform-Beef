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

    public class WaypointBehaviorBase : TickableInterface
    {
        public BasicArrayList ownedWaypointList;
        public bool waypointOverridesAttacking;
        public WaypointBase waypoint;
        public BasicArrayList steeringVisitorList;

        public void jfields_WaypointBehaviorBase()
        {
            this.waypointOverridesAttacking = true;
            this.waypoint = WaypointBase.NULL_WAYPOINT_BASE;
            this.steeringVisitorList = new BasicArrayListD();
        }
    

        public this()
        {
            this.jfields_WaypointBehaviorBase();
        this.ownedWaypointList = new BasicArrayListS(1);
        }
    

        public virtual String getName()
        {
        return JR.getClass(this);
        }
    

        public virtual bool isRunning()
        {
        return false;
        }
    

        public virtual void processTick(AllBinaryLayerManager allBinaryLayerManager)
        {
        }
    

        public virtual BasicArrayList getOwnedWaypointList()
        {
        return this.ownedWaypointList;
        }
    

        public virtual WaypointBase getWaypoint()
        {
        return this.waypoint;
        }
    

        public virtual void setWaypoint(WaypointBase waypoint)
        {
        this.waypoint = waypoint;
        }
    

        public virtual BasicArrayList getSteeringVisitorList()
        {
        return this.steeringVisitorList;
        }
    

        public virtual String getMovementLogicAsString()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual bool isWaypointListEmptyOrOnlyTargets()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual bool isInSensorRange(CollidableDestroyableDamageableLayer layerInterface, int32 targetDistance)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual CollidableDestroyableDamageableLayer getCurrentTargetLayerInterface()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual String getCurrentTargetingStateString()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual bool isTrackingWaypoint()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual GeographicMapCellPosition getCurrentPathGeographicMapCellPosition()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual GeographicMapCellHistory getCurrentGeographicMapCellHistory()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual bool isWaypointOverridesAttacking()
        {
        return this.waypointOverridesAttacking;
        }
    

        public virtual GeographicMapCellPosition getNextUnvisitedPathGeographicMapCellPosition()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual bool needToMove()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void setWaypointPathsList(BasicArrayList waypointPathsList)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual BasicArrayList getWaypointPathsList()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void setTarget(PathFindingLayerInterface layerInterface)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual void setTargetWithDistance(PathFindingLayerInterface layerInterface, int32 anotherTargetDistance)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual void clearTarget()
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual void updatePathOnTargetMove(String reason)
        {
        }
    }
}

