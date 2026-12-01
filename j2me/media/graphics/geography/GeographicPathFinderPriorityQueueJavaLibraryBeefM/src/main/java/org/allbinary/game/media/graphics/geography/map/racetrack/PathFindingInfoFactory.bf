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
        public PathFindingInfo pathFindingInfo;
        public PathFinder pathFinder;
        public static PathFindingInfoFactory instance;
        public static int32 MAX;

        static this()
        {
            PathFindingInfoFactory.instance = new PathFindingInfoFactory();
            PathFindingInfoFactory.MAX = 32768;
        }
    

        public static PathFindingInfoFactory getInstance()
        {
        return PathFindingInfoFactory.instance;
        }
    

        public static void initMax(int32 max)
        {
        PathFindingInfoFactory.MAX = max;
        }
    

        public this()
        {
        this.pathFindingInfo = new PathFindingInfo(new PathFindingNodeCostInfoFactory(PathFindingInfoFactory.MAX), new BasicArrayListS(1), new BasicArrayListS(1));
        this.pathFinder = new PathFinder();
        }
    

        public override PathFindingInfo getInstancePathFindingInfo(BasicGeographicMap geographicMapInterface, int32[][] mapArray)
        {
        PathFindingInfo pathFindingInfo = new PathFindingInfo(this.pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface(), new BasicArrayListS(1), new BasicArrayListS(1));
        RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance().init();
        this.init(geographicMapInterface, pathFindingInfo, mapArray);
        this.pathFinder.init(geographicMapInterface);
        pathFindingInfo.setPathFinder(this.pathFinder);
        return pathFindingInfo;
        }
    

        public override void init(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int32[][] mapArray)
        {
        base.init(geographicMapInterface, pathFindingInfo, mapArray);
        this.buildPathFindingNodes(geographicMapInterface, pathFindingInfo, mapArray);
        }
    

        public void buildPathFindingNodesForCellPosition(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int32[][] mapArray, GeographicMapCellPosition cellPosition)
        {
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

