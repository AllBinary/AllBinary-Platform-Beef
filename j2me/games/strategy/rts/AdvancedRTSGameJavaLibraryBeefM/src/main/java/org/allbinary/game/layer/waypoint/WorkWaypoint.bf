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

    public class WorkWaypoint : Waypoint
    {
        public static Object ID;

        static this()
        {
            WorkWaypoint.ID = SmallIntegerSingletonFactory.getInstance().getAt(25);
        }
    

        public this(PathFindingLayerInterface ownerLayer) : base(ownerLayer, WorkSound.getInstance())
        {
        
        }
    

        public override void visit(UnitLayer unitLayer)
        {
        if (unitLayer.getGroupInterface()[0] != this.ownerLayer.getGroupInterface()[0])
        {
            return;
        }
        int32 size = this.getConnectedWaypointList().size();
        if (size > 0)
        {
            BasicArrayList occupyList = this.ownerLayer.getGeographicMapCellPositionArea().getOccupyingGeographicMapCellPositionList();
            bool outOfResources = true;
            GeologicalGeographicMapCellPosition geologicalGeographicMapCellPosition = null;
            GeologicalResource geologicalResource = null;
            for (int32 index = occupyList.size(); (--index) >= 0; )
            {
                geologicalGeographicMapCellPosition = ((GeologicalGeographicMapCellPosition)(Object)(occupyList.get(index)));
                geologicalResource = geologicalGeographicMapCellPosition.getGeologicalResource();
                if (geologicalResource.getTotal() >= 1)
                {
                    outOfResources = false;
                    int32 maxResourceLoad = ((int32)(unitLayer.getMaxResourceLoad()));
                    geologicalResource.remove(maxResourceLoad);
                    unitLayer.setLoad(maxResourceLoad);
                }
            }
            WaypointInfoHudPaintable waypointInfoHudPaintable = ((WaypointInfoHudPaintable)(Object)(this.ownerLayer.getHudPaintable()));
            if (JR.same(this.ownerLayer, waypointInfoHudPaintable.getRtsLayer()))
            {
                waypointInfoHudPaintable.updateSelectionInfo();
            }
            if (!(outOfResources))
            {
                UnitWaypointBehavior unitWaypointBehavior = ((UnitWaypointBehavior)(Object)(unitLayer.getWaypointBehavior()));
                RTSLayer rtsLayer = null;
                while (this.getConnectedWaypointList().size() > 0)
                {
                    rtsLayer = ((RTSLayer)(Object)(this.getConnectedWaypointList().get(0)));
                    if (rtsLayer.isDestroyed())
                    {
                        this.getConnectedWaypointList().remove(rtsLayer);
                    }
                    else
                    {
                        unitWaypointBehavior.insertWaypoint(0, rtsLayer);
                        break;
                    }
                }
            }
        }
        }
    

        public override int32 getType()
        {
        return 2;
        }
    }
}

