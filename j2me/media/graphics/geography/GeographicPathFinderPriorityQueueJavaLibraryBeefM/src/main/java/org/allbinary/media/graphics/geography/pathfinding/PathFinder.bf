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

    public class PathFinder : GeographicPathFinderBase
    {
        public LogUtil logUtil;
        public BasicArrayListUtil basicArrayListUtil;
        public MathUtil mathUtil;
        public ABPriorityQueue openPriorityQueue;
        public ABHashSet closedSet;
        public Object geographicMapInterface;
        public PathFindingNodeCost[][] costArray;

        public this()
        {
            this.jfields_PathFinder();
        }

        public void jfields_PathFinder()
        {
            this.logUtil = LogUtil.getInstance();
            this.basicArrayListUtil = BasicArrayListUtil.getInstance();
            this.mathUtil = MathUtil.getInstance();
            this.openPriorityQueue = new ABPriorityQueue();
            this.closedSet = new ABHashSet();
            this.geographicMapInterface = NullUtil.getInstance().NULL_OBJECT;
            this.costArray = PathFindingNodeCost.NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY;
        }
    

        public virtual void init(BasicGeographicMap geographicMapInterface)
        {
        this.geographicMapInterface = geographicMapInterface;
        AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        this.costArray = JR.newArray2<PathFindingNodeCost>(tiledLayer.getColumns(), tiledLayer.getRows());
        BasicGeographicMapCellPositionFactory basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        PathFindingNodeCost node = null;
        int32 sizeX = ((int32)this.costArray.Count);
        int32 sizeY = ((int32)this.costArray[0].Count);
        for (int32 column = 0; column < sizeX; column++)
        {
            for (int32 row = 0; row < sizeY; row++)
            {
                GeographicMapCellType geographicMapCellType = geographicMapInterface.getCellTypeAt(basicGeographicMapCellPositionFactory.getAt(column, row));
                RaceTrackGeographicMapCellType raceTrackGeographicMapCellType = ((RaceTrackGeographicMapCellType)(Object)(geographicMapCellType));
                node = new PathFindingNodeCost(NullUtil.getInstance().NULL_OBJECT, basicGeographicMapCellPositionFactory.getAt(column, row), new PathFindingNodeCostInfo(((int64)(raceTrackGeographicMapCellType.getTravelCost())), ((int64)(-1))));
                this.costArray[column][row] = node;
            }
        }
        }
    

        public override BasicArrayList searchTotalPath(BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList, int32 totalPaths)
        {
        {
            return this.search(((PathFindingNode)(Object)(startPathFindingNodeList.get(0))), ((PathFindingNode)(Object)(endPathFindingNodeList.get(0))));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "search", e);
            return this.basicArrayListUtil.getImmutableInstance();
        }
        }
    

        public override BasicArrayList searchTotalPathN(BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList, int32 totalPaths, MultipassState multipassState)
        {
        if (multipassState.step == 0)
        {
            multipassState.step++;
        }
        else if (multipassState.step == 1)
        {
            this.searchStart(((PathFindingNode)(Object)(startPathFindingNodeList.get(0))), ((PathFindingNode)(Object)(endPathFindingNodeList.get(0))), multipassState);
        }
        else if (multipassState.step == 2)
        {
            return this.searchN(((PathFindingNode)(Object)(startPathFindingNodeList.get(0))), ((PathFindingNode)(Object)(endPathFindingNodeList.get(0))), multipassState);
        }
        return this.basicArrayListUtil.getImmutableInstance();
        }
    

        public virtual BasicArrayList search(PathFindingNode startPathFindingNode, PathFindingNode endPathFindingNode)
        {
        BasicArrayList list = this.findPath(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition);
        BasicArrayList pathList = new BasicArrayListD();
        pathList.add(list);
        return pathList;
        }
    

        public virtual void searchStart(PathFindingNode startPathFindingNode, PathFindingNode endPathFindingNode, MultipassState multipassState)
        {
        this.findPathStart(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition, multipassState);
        }
    

        public virtual BasicArrayList searchN(PathFindingNode startPathFindingNode, PathFindingNode endPathFindingNode, MultipassState multipassState)
        {
        BasicArrayList list = this.findPathEnd(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition, multipassState);
        if (list == null)
        {
            return this.basicArrayListUtil.getImmutableInstance();
        }
        BasicArrayList pathList = new BasicArrayListD();
        pathList.add(list);
        multipassState.iteration = 0;
        multipassState.step = 0;
        return pathList;
        }
    

        public virtual BasicArrayList findPath(GeographicMapCellPosition start, GeographicMapCellPosition target)
        {
        this.openPriorityQueue.clear();
        this.closedSet.clear();
        int64 discoveryCalculation = 0L;
        PathFindingNodeCost node = null;
        int32 targetColumn = target.getColumn();
        int32 targetRow = target.getRow();
        int32 sizeX = ((int32)this.costArray.Count);
        int32 sizeY = ((int32)this.costArray[0].Count);
        for (int32 column = 0; column < sizeX; column++)
        {
            for (int32 row = 0; row < sizeY; row++)
            {
                discoveryCalculation = (((int64)(this.mathUtil.abs(column - targetColumn)))) + this.mathUtil.abs(row - targetRow);
                node = this.costArray[column][row];
                node.pathFindingNodeCostInfoP.totalCostP = 0;
                node.pathFindingNodeCostInfoP.costToEndP = discoveryCalculation;
            }
        }
        PathFindingNodeCost startNode = this.costArray[start.getColumn()][start.getRow()];
        this.openPriorityQueue.add(startNode);
        BasicGeographicMap geographicMapInterface = ((BasicGeographicMap)(Object)(this.geographicMapInterface));
        BasicGeographicMapCellPositionFactory basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        AllBinaryTiledLayer allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        PathFindingNodeCost targetNode = this.costArray[target.getColumn()][target.getRow()];
        PathFindingNodeCost current = null;
        repeat
        {
            current = this.openPriorityQueue.poll();
            this.closedSet.add(current);
            if (JR.equals(current, targetNode))
            {
                return this.extractPath(start, current);
            }
            PathFindingNodeCost neighbor = null;
            PathFindingNodeCostInfo neighborInfo = null;
            int64 calculatedCost = 0L;
            for (int32 column = current.geographicMapCellPosition.getColumn() - 1; column < (current.geographicMapCellPosition.getColumn() + 2); column++)
            {
                for (int32 row = current.geographicMapCellPosition.getRow() - 1; row < (current.geographicMapCellPosition.getRow() + 2); row++)
                {
                    if (((((column > 0) && (row > 0)) && (column < allBinaryTiledLayer.getColumns())) && (row < allBinaryTiledLayer.getRows())) && geographicMapInterface.isOnMap(basicGeographicMapCellPositionFactory.getAt(column, row)))
                    {
                        neighbor = this.costArray[column][row];
                        if (this.closedSet.contains(neighbor))
                        {
                            continue;
                        }
                        neighborInfo = neighbor.pathFindingNodeCostInfoP;
                        calculatedCost = (neighborInfo.costToEndP + neighborInfo.costFromStartP) + current.pathFindingNodeCostInfoP.totalCostP;
                        if ((calculatedCost < neighborInfo.totalCostP) || (!(this.openPriorityQueue.contains(neighbor))))
                        {
                            neighborInfo.totalCostP = calculatedCost;
                            neighbor.parent = current;
                            if (!(this.openPriorityQueue.contains(neighbor)))
                            {
                                if (geographicMapInterface.isOfFourDirections(current.geographicMapCellPosition, neighbor.geographicMapCellPosition))
                                {
                                    this.openPriorityQueue.add(neighbor);
                                }
                            }
                        }
                    }
                }
            }
        } while (!(this.openPriorityQueue.isEmpty()));
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void findPathStart(GeographicMapCellPosition start, GeographicMapCellPosition target, MultipassState multipassState)
        {
        this.openPriorityQueue.clear();
        this.closedSet.clear();
        int64 discoveryCalculation = 0L;
        PathFindingNodeCost node = null;
        int32 targetColumn = target.getColumn();
        int32 targetRow = target.getRow();
        int32 sizeX = ((int32)this.costArray.Count);
        int32 sizeY = ((int32)this.costArray[0].Count);
        for (int32 column = 0; column < sizeX; column++)
        {
            for (int32 row = 0; row < sizeY; row++)
            {
                discoveryCalculation = (((int64)(this.mathUtil.abs(column - targetColumn)))) + this.mathUtil.abs(row - targetRow);
                node = this.costArray[column][row];
                node.pathFindingNodeCostInfoP.totalCostP = 0;
                node.pathFindingNodeCostInfoP.costToEndP = discoveryCalculation;
            }
        }
        PathFindingNodeCost startNode = this.costArray[start.getColumn()][start.getRow()];
        this.openPriorityQueue.add(startNode);
        multipassState.step++;
        }
    

        public virtual BasicArrayList findPathEnd(GeographicMapCellPosition start, GeographicMapCellPosition target, MultipassState multipassState)
        {
        BasicGeographicMap geographicMapInterface = ((BasicGeographicMap)(Object)(this.geographicMapInterface));
        BasicGeographicMapCellPositionFactory basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        AllBinaryTiledLayer allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        PathFindingNodeCost targetNode = this.costArray[target.getColumn()][target.getRow()];
        PathFindingNodeCost current = null;
        int32 total = 0;
        repeat
        {
            current = this.openPriorityQueue.poll();
            this.closedSet.add(current);
            if (JR.equals(current, targetNode))
            {
                return this.extractPath(start, current);
            }
            PathFindingNodeCost neighbor = null;
            PathFindingNodeCostInfo neighborInfo = null;
            int64 calculatedCost = 0L;
            for (int32 column = current.geographicMapCellPosition.getColumn() - 1; column < (current.geographicMapCellPosition.getColumn() + 2); column++)
            {
                for (int32 row = current.geographicMapCellPosition.getRow() - 1; row < (current.geographicMapCellPosition.getRow() + 2); row++)
                {
                    if (((((column > 0) && (row > 0)) && (column < allBinaryTiledLayer.getColumns())) && (row < allBinaryTiledLayer.getRows())) && geographicMapInterface.isOnMap(basicGeographicMapCellPositionFactory.getAt(column, row)))
                    {
                        neighbor = this.costArray[column][row];
                        if (this.closedSet.contains(neighbor))
                        {
                            continue;
                        }
                        neighborInfo = neighbor.pathFindingNodeCostInfoP;
                        calculatedCost = (neighborInfo.costToEndP + neighborInfo.costFromStartP) + current.pathFindingNodeCostInfoP.totalCostP;
                        if ((calculatedCost < neighborInfo.totalCostP) || (!(this.openPriorityQueue.contains(neighbor))))
                        {
                            neighborInfo.totalCostP = calculatedCost;
                            neighbor.parent = current;
                            if (!(this.openPriorityQueue.contains(neighbor)))
                            {
                                if (geographicMapInterface.isOfFourDirections(current.geographicMapCellPosition, neighbor.geographicMapCellPosition))
                                {
                                    this.openPriorityQueue.add(neighbor);
                                }
                            }
                        }
                    }
                }
            }
            total++;
            if (total > 10)
            {
                return this.basicArrayListUtil.getImmutableInstance();
            }
        } while (!(this.openPriorityQueue.isEmpty()));
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public BasicArrayList extractPath(GeographicMapCellPosition start, PathFindingNodeCost current)
        {
            var current = current;
        BasicArrayList path = new BasicArrayListD();
        while (!JR.same(current.parent, NullUtil.getInstance().NULL_OBJECT))
        {
            path.add(current.geographicMapCellPosition);
            current = ((PathFindingNodeCost)(Object)(current.parent));
        }
        path.add(start);
        this.basicArrayListUtil.reverse(path);
        return path;
        }
    }
}

