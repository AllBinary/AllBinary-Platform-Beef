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

    public class PathFinderGraphHackVisitor : BasePathFinderGraphVisitor
    {
        public LogUtil logUtil;

        public void jfields_PathFinderGraphHackVisitor()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(BasicGeographicMap geographicMapInterface, int32 edgeMinimum, int32 minPathWeight, int32 maxPathWeight) : base(geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight)
        {
            this.jfields_PathFinderGraphHackVisitor();
        
        }
    

        public override void visit(SimpleWeightedGraph graph, BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList)
        {
        this.fixStart(graph, startPathFindingNodeList);
        this.fixEnd(graph, endPathFindingNodeList);
        this.fixOverPassEdges(graph);
        }
    

        public void fixStart(SimpleWeightedGraph graph, BasicArrayList startPathFindingNodeList)
        {
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = this.geographicMapInterface.getGeographicMapCellPositionFactory();
        AllBinaryTiledLayer tiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        for (int32 index = startPathFindingNodeList.size() - 1; index >= 0; index--)
        {
            PathFindingNode startPathFindingNode = ((PathFindingNode)(Object)(startPathFindingNodeList.get(index)));
            GeographicMapCellPosition geographicMapCellPosition = startPathFindingNode.geographicMapCellPosition;
            int32 column = geographicMapCellPosition.getColumn();
            int32 row = geographicMapCellPosition.getRow();
            int32 nextRow = row + 1;
            if (tiledLayer.isOnTileLayer(column, nextRow))
            {
                GeographicMapCellPosition geographicMapCellPositionNeighbor = geographicMapCellPositionFactory.getAt(column, nextRow);
                graph.removeEdge(geographicMapCellPosition, geographicMapCellPositionNeighbor);
            }
        }
        }
    

        public void fixEnd(SimpleWeightedGraph graph, BasicArrayList endPathFindingNodeList)
        {
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = this.geographicMapInterface.getGeographicMapCellPositionFactory();
        AllBinaryTiledLayer tiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        for (int32 index = endPathFindingNodeList.size() - 1; index >= 0; index--)
        {
            PathFindingNode endPathFindingNode = ((PathFindingNode)(Object)(endPathFindingNodeList.get(index)));
            GeographicMapCellPosition geographicMapCellPosition = endPathFindingNode.geographicMapCellPosition;
            graph.addVertex(geographicMapCellPosition);
            int32 column = geographicMapCellPosition.getColumn();
            int32 row = geographicMapCellPosition.getRow();
            int32 nextRow = row + 1;
            if (tiledLayer.isOnTileLayer(column, nextRow))
            {
                GeographicMapCellPosition geographicMapCellPositionNeighbor = geographicMapCellPositionFactory.getAt(column, nextRow);
                graph.addEdge(geographicMapCellPosition, geographicMapCellPositionNeighbor);
            }
        }
        }
    

        public void fixOverPassEdges(SimpleWeightedGraph graph)
        {
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = this.geographicMapInterface.getGeographicMapCellPositionFactory();
        RaceTrackGeographicMap raceTrackGeographicMap = ((RaceTrackGeographicMap)(Object)(this.geographicMapInterface));
        CellPosition[] CellPositionArray = raceTrackGeographicMap.getRaceTrackData().getOverPassGeographicMapCellPositionArray();
        for (int32 index = ((int32)CellPositionArray.Count) - 1; index >= 0; index--)
        {
            CellPosition overPassGeographicMapCellPosition = CellPositionArray[index];
            this.logUtil.putF(JR.cat(JR.cat(JR.cat("Fixing Over Pass: ", JR.str(overPassGeographicMapCellPosition.getColumn())), ", "), JR.str(overPassGeographicMapCellPosition.getRow())), this, "fixOverPassEdges");
            GeographicMapCellPosition underPassGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(overPassGeographicMapCellPosition.getColumn(), overPassGeographicMapCellPosition.getRow());
            GeographicMapCellPosition rightUnderPassGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(overPassGeographicMapCellPosition.getColumn() + 1, overPassGeographicMapCellPosition.getRow());
            GeographicMapCellPosition leftUnderPassGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(overPassGeographicMapCellPosition.getColumn() - 1, overPassGeographicMapCellPosition.getRow());
            graph.removeEdge(underPassGeographicMapCellPosition, rightUnderPassGeographicMapCellPosition);
            graph.removeEdge(underPassGeographicMapCellPosition, leftUnderPassGeographicMapCellPosition);
            graph.addVertex(overPassGeographicMapCellPosition);
            graph.addEdge(overPassGeographicMapCellPosition, rightUnderPassGeographicMapCellPosition);
            graph.addEdge(overPassGeographicMapCellPosition, leftUnderPassGeographicMapCellPosition);
        }
        }
    

        public override void fixPath(BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList, BasicArrayList pathList)
        {
        for (int32 index = startPathFindingNodeList.size() - 1; index >= 0; index--)
        {
            PathFindingNode endPathFindingNode = ((PathFindingNode)(Object)(endPathFindingNodeList.get(index)));
            PathFindingNode startPathFindingNode = ((PathFindingNode)(Object)(startPathFindingNodeList.get(index)));
            if (BasicGeographicMapUtil.getInstance().isSameCellPosition(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition))
            {
                if (pathList.remove(endPathFindingNode.geographicMapCellPosition))
                {
                    pathList.remove(startPathFindingNode.geographicMapCellPosition);
                    pathList.addAt(0, startPathFindingNode.geographicMapCellPosition);
                }
            }
        }
        this.removeOverPassEdges(pathList);
        }
    

        public void removeOverPassEdges(BasicArrayList pathList)
        {
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = this.geographicMapInterface.getGeographicMapCellPositionFactory();
        RaceTrackGeographicMap raceTrackGeographicMap = ((RaceTrackGeographicMap)(Object)(this.geographicMapInterface));
        CellPosition[] CellPositionArray = raceTrackGeographicMap.getRaceTrackData().getOverPassGeographicMapCellPositionArray();
        for (int32 index = ((int32)CellPositionArray.Count) - 1; index >= 0; index--)
        {
            CellPosition overPassGeographicMapCellPosition = CellPositionArray[index];
            GeographicMapCellPosition underPassGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(overPassGeographicMapCellPosition.getColumn(), overPassGeographicMapCellPosition.getRow());
            int32 indexOf = pathList.indexOf(overPassGeographicMapCellPosition);
            if (indexOf != (-1))
            {
                pathList.set(indexOf, underPassGeographicMapCellPosition);
            }
        }
        }
    

        public override bool isValid(GraphPath graphPath)
        {
        if (((graphPath.getEdgeList().size() > this.edgeMinimum) && (graphPath.getWeight() < this.maxPathWeight)) && (graphPath.getWeight() > this.minPathWeight))
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    }
}

