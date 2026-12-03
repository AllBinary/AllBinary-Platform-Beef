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

    public class Waypoint : WaypointBase, BuildingEventListenerInterface
    {
        public LogUtil logUtil;
        public BasicArrayListUtil basicArrayListUtil;
        public PathFindingLayerInterface ownerLayer;
        public BasicArrayList endList;
        public BasicArrayList[][] paths;

        public void jfields_Waypoint()
        {
            this.logUtil = LogUtil.getInstance();
            this.basicArrayListUtil = BasicArrayListUtil.getInstance();
            this.endList = this.basicArrayListUtil.getImmutableInstance();
            this.paths = this.basicArrayListUtil.NULL_ARRAY_OF_ARRAY;
        }
    

        public this(PathFindingLayerInterface ownerLayer, Sound sound) : base(sound)
        {
            this.jfields_Waypoint();
        
        this.ownerLayer = ownerLayer;
        }
    

        public override void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
        {
        base.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        GeographicMapCompositeInterface geographicMapCompositeInterface = ((GeographicMapCompositeInterface)(Object)(allBinaryGameLayerManager));
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        if (!JR.same(this.paths, this.basicArrayListUtil.NULL_ARRAY_OF_ARRAY))
        {
            { JR.Throw(new JRuntimeException()); return; }
        }
        this.endList = this.ownerLayer.getEndGeographicMapCellPositionList();
        this.paths = JR.newArray2<BasicArrayList>(tiledLayer.getColumns(), tiledLayer.getRows());
        this.clearPaths();
        }
    

        public virtual void releaseCachedPaths()
        {
        for (int32 columnIndex = ((int32)this.paths.Count); (--columnIndex) >= 0; )
        {
            for (int32 rowIndex = ((int32)this.paths.Count); (--rowIndex) >= 0; )
            {
                BasicArrayList pathsList = this.paths[columnIndex][rowIndex];
                if (!JR.same(pathsList, this.basicArrayListUtil.getImmutableInstance()))
                {
                    BasicGeographicMapExtractedPathsCacheFactory.getInstance().release(pathsList);
                }
            }
        }
        }
    

        public override BasicArrayList getPathsListFromCacheOnly(GeographicMapCellPosition geographicMapCellPosition)
        {
        return this.paths[geographicMapCellPosition.getColumn()][geographicMapCellPosition.getRow()];
        }
    

        public override BasicArrayList getPathsListRunnable(GeographicMapCellPosition geographicMapCellPosition)
        {
        BasicArrayList pathsList = this.paths[geographicMapCellPosition.getColumn()][geographicMapCellPosition.getRow()];
        if (JR.same(pathsList, this.basicArrayListUtil.getImmutableInstance()))
        {
            pathsList = this.createPaths(geographicMapCellPosition);
            this.paths[geographicMapCellPosition.getColumn()][geographicMapCellPosition.getRow()] = pathsList;
        }
        return pathsList;
        }
    

        public virtual GeographicMapCellPosition getEndGeographicMapCellPosition(GeographicMapCellPosition startGeographicMapCellPosition)
        {
        GeographicMapCellPosition endGeographicMapCellPosition = ((GeographicMapCellPosition)(Object)(this.basicArrayListUtil.getRandom(this.endList)));
        if (JR.same(startGeographicMapCellPosition, endGeographicMapCellPosition))
        {
            for (int32 index = this.endList.size() - 1; index >= 0; index--)
            {
                endGeographicMapCellPosition = ((GeographicMapCellPosition)(Object)(this.endList.get(index)));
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
        if (this.endList.size() == 0)
        {
            return this.basicArrayListUtil.getImmutableInstance();
        }
        GeographicMapCellPosition endGeographicMapCellPosition = this.getEndGeographicMapCellPosition(startGeographicMapCellPosition);
        if (endGeographicMapCellPosition == null)
        {
            return this.basicArrayListUtil.getImmutableInstance();
        }
        if (JR.same(startGeographicMapCellPosition, endGeographicMapCellPosition))
        {
            if (this.ownerLayer.shouldHandleStartSameAsEnd())
            {
                return this.basicArrayListUtil.getImmutableInstance();
            }
            else
            {
                { JR.Throw(new JException(JR.cat("Start should not be End: ", JR.str(this.endList.size())))); return default; }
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
        this.clearPaths();
        }
    

        public void clearPaths()
        {
        for (int32 columnIndex = ((int32)this.paths.Count); (--columnIndex) >= 0; )
        {
            for (int32 rowIndex = ((int32)this.paths.Count); (--rowIndex) >= 0; )
            {
                this.paths[columnIndex][rowIndex] = this.basicArrayListUtil.getImmutableInstance();
            }
        }
        }
    

        public override void reset()
        {
        this.getConnectedWaypointList().clear();
        this.releaseCachedPaths();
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

