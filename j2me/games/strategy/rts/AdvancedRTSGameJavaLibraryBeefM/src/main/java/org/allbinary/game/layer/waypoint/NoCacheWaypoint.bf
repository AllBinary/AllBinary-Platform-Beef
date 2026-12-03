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

    public class NoCacheWaypoint : WaypointBase, BuildingEventListenerInterface
    {
        public PathFindingLayerInterface ownerLayer;
    

        public this(PathFindingLayerInterface ownerLayer, Sound sound) : base(sound)
        {
        
        this.ownerLayer = ownerLayer;
        }
    

        public override void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
        {
        base.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        }
    

        public virtual void releaseCachedPaths()
        {
        }
    

        public override BasicArrayList getPathsListFromCacheOnly(GeographicMapCellPosition geographicMapCellPosition)
        {
        return BasicArrayListUtil.getInstance().getImmutableInstance();
        }
    

        public override BasicArrayList getPathsListRunnable(GeographicMapCellPosition geographicMapCellPosition)
        {
        return this.createPaths(geographicMapCellPosition);
        }
    

        public virtual GeographicMapCellPosition getEndGeographicMapCellPosition(GeographicMapCellPosition startGeographicMapCellPosition)
        {
        BasicArrayList endList = this.ownerLayer.getEndGeographicMapCellPositionList();
        GeographicMapCellPosition endGeographicMapCellPosition = ((GeographicMapCellPosition)(Object)(BasicArrayListUtil.getInstance().getRandom(endList)));
        if (JR.same(startGeographicMapCellPosition, endGeographicMapCellPosition))
        {
            for (int32 index = endList.size() - 1; index >= 0; index--)
            {
                endGeographicMapCellPosition = ((GeographicMapCellPosition)(Object)(endList.get(index)));
                if (!JR.same(startGeographicMapCellPosition, endGeographicMapCellPosition))
                {
                    break;
                }
            }
        }
        return endGeographicMapCellPosition;
        }
    

        public BasicArrayList createPaths(GeographicMapCellPosition startGeographicMapCellPosition)
        {
        GeographicMapCellPosition endGeographicMapCellPosition = this.getEndGeographicMapCellPosition(startGeographicMapCellPosition);
        if (endGeographicMapCellPosition == null)
        {
            return BasicArrayListUtil.getInstance().getImmutableInstance();
        }
        if (JR.same(startGeographicMapCellPosition, endGeographicMapCellPosition))
        {
            if (this.ownerLayer.shouldHandleStartSameAsEnd())
            {
                return BasicArrayListUtil.getInstance().getImmutableInstance();
            }
            else
            {
                { JR.Throw(new JException(JR.cat("Start should not be End: ", JR.str(endGeographicMapCellPosition)))); return default; }
            }
        }
        GeographicMapCompositeInterface geographicMapCompositeInterface = ((GeographicMapCompositeInterface)(Object)(this.allBinaryGameLayerManagerP));
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        RaceTrackGeographicMap raceTrackGeographicMap = ((RaceTrackGeographicMap)(Object)(geographicMapInterface));
        GeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory = raceTrackGeographicMap.getGeographicMapCellTypeFactory();
        CustomMapGenerator customMapGenerator = ((CustomMapGenerator)(Object)(raceTrackGeographicMap.getCustomMapGenerator()));
        customMapGenerator.copyMapIntoCustomMap();
        int32[][] customMapArray = customMapGenerator.getCustomMapArray();
        customMapArray[startGeographicMapCellPosition.getRow()][startGeographicMapCellPosition.getColumn()] = raceTrackGeographicMapCellTypeFactory.getStartType();
        customMapArray[endGeographicMapCellPosition.getRow()][endGeographicMapCellPosition.getColumn()] = raceTrackGeographicMapCellTypeFactory.getEndType();
        PathFindingInfo pathFindingInfo = PathFindingInfoFactory.getInstance().getInstancePathFindingInfo(raceTrackGeographicMap, customMapArray);
        BasicArrayList list = PathGenerator.getInstance().getInstanceNoCache(geographicMapInterface, pathFindingInfo, 2);
        if (list.size() < 1)
        {
            { JR.Throw(new JException("Path may have been cleared by clearing caching")); return default; }
        }
        return list;
        }
    

        public override void onEvent(AllBinaryEventObject eventObject)
        {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
        }
    

        public virtual void onBuildingEvent(RTSLayerEvent event)
        {
        }
    

        public override void reset()
        {
        this.getConnectedWaypointList().clear();
        }
    

        public override void visit(PathFindingLayerInterface unitLayer)
        {
        if (unitLayer.getGroupInterface()[0] != this.ownerLayer.getGroupInterface()[0])
        {
            return;
        }
        int32 size = this.getConnectedWaypointList().size();
        if (size > 0)
        {
            UnitWaypointBehavior unitWaypointBehavior = ((UnitWaypointBehavior)(Object)(unitLayer.getWaypointBehavior()));
            while (this.getConnectedWaypointList().size() > 0)
            {
                CollidableDestroyableDamageableLayer rtsLayer = ((CollidableDestroyableDamageableLayer)(Object)(this.getConnectedWaypointList().get(0)));
                if (rtsLayer.isDestroyed())
                {
                    this.getConnectedWaypointList().remove(rtsLayer);
                }
                else
                {
                    unitLayer.handleCost(this.ownerLayer);
                    unitWaypointBehavior.insertWaypoint(0, rtsLayer);
                    break;
                }
            }
        }
        }
    }
}

