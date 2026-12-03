// Generated Code Do Not Modify
//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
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

    public class PathFindingInfoFactory : BasePathFindingInfoFactory
    {
        public int32 MAX_DIRECTIONS;
        public PathFindingInfo pathFindingInfo;
        public BasicGeographicMapGraph basicGeographicMapGraph;
        public BasicGeographicMapPathFinder basicGeographicMapPathFinder;
        public PathFinderGraphVisitorFactoryBase pathFinderGraphVisitorFactoryInterface;
        public static PathFindingInfoFactory instance;

        public void jfields_PathFindingInfoFactory()
        {
            this.MAX_DIRECTIONS = 4;
        }
    

        public static PathFindingInfoFactory getInstance()
        {
        return PathFindingInfoFactory.instance;
        }
    

        public static void initMax(int32 max)
        {
        PathFindingInfoFactory.instance = new PathFindingInfoFactory(new SimplePathFinderGraphVisitorFactory(1, 1, JInteger.MAX_VALUE), max);
        }
    

        public this(PathFinderGraphVisitorFactoryBase pathFinderGraphVisitorFactoryInterface, int32 max)
        {
            this.jfields_PathFindingInfoFactory();
        CommonStrings commonStrings = CommonStrings.getInstance();
        PreLogUtil.put("Using Dynamic Path Finding", this, commonStrings.GET_INSTANCE);
        this.basicGeographicMapPathFinder = new BasicGeographicMapPathFinder(max);
        this.pathFindingInfo = new PathFindingInfo(new PathFindingNodeCostInfoFactory(max), new BasicArrayListS(1), new BasicArrayListS(1));
        this.basicGeographicMapGraph = new BasicGeographicMapGraph(((PathFindingNodeCostInfoFactory)(Object)(this.pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface())));
        this.pathFinderGraphVisitorFactoryInterface = pathFinderGraphVisitorFactoryInterface;
        }
    

        public override PathFindingInfo getInstancePathFindingInfo(BasicGeographicMap geographicMapInterface, int32[][] mapArray)
        {
        PathFindingInfo pathFindingInfo = new PathFindingInfo(this.pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface(), new BasicArrayListS(1), new BasicArrayListS(1));
        RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance().init();
        this.init(geographicMapInterface, pathFindingInfo, mapArray);
        this.basicGeographicMapPathFinder.init(geographicMapInterface, this.basicGeographicMapGraph, this.pathFinderGraphVisitorFactoryInterface.getInstance(geographicMapInterface));
        pathFindingInfo.setPathFinder(this.basicGeographicMapPathFinder);
        return pathFindingInfo;
        }
    

        public override void init(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int32[][] mapArray)
        {
        base.init(geographicMapInterface, pathFindingInfo, mapArray);
        this.buildPathFindingNodes(geographicMapInterface, pathFindingInfo, mapArray);
        }
    

        public void buildPathFindingNodesForCellPosition(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int32[][] mapArray, GeographicMapCellPosition cellPosition)
        {
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        int32 cellTypeId = mapArray[cellPosition.getRow()][cellPosition.getColumn()];
        GeographicMapCellType geographicMapCellType = GeographicMapCellTypeFactory.getInstance().get(geographicMapInterface.getCellTypeFromMapCellTypeInt(cellTypeId));
        RaceTrackGeographicMapCellType raceTrackGeographicMapCellType = ((RaceTrackGeographicMapCellType)(Object)(geographicMapCellType));
        AllBinaryTiledLayer allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        PathFindingNodeCostInfoFactoryBase pathFindingNodeCostInfoFactoryInterface = pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface();
        BasicGeographicMapUtil basicGeographicMapUtil = BasicGeographicMapUtil.getInstance();
        int32 row = 0;
        int32 column = 0;
        GeographicMapCellPosition goingToGeographicMapCellPosition = null;
        int32 costFromStart = 0;
        int32 costToEnd = 0;
        for (int32 index = 0; index < this.MAX_DIRECTIONS; index++)
        {
            row = basicGeographicMapUtil.getBorderingRow(index, cellPosition);
            column = basicGeographicMapUtil.getBorderingColumn(index, cellPosition);
            if ((((row < allBinaryTiledLayer.getRows()) && (column < allBinaryTiledLayer.getColumns())) && (row >= 0)) && (column >= 0))
            {
                goingToGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(column, row);
                costFromStart = raceTrackGeographicMapCellType.getTravelCost();
                costToEnd = costFromStart;
                pathFindingNodeCostInfoFactoryInterface.create(geographicMapInterface, goingToGeographicMapCellPosition, cellPosition, costFromStart, costToEnd);
            }
        }
        }
    

        public void buildPathFindingNodes(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int32[][] mapArray)
        {
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        AllBinaryTiledLayer allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        int32 totalColumns = allBinaryTiledLayer.getColumns();
        int32 totalRows = allBinaryTiledLayer.getRows();
        for (int32 column = 0; column < totalColumns; column++)
        {
            for (int32 row = 0; row < totalRows; row++)
            {
                this.buildPathFindingNodesForCellPosition(geographicMapInterface, pathFindingInfo, mapArray, geographicMapCellPositionFactory.getAt(column, row));
            }
        }
        }
    }
}

