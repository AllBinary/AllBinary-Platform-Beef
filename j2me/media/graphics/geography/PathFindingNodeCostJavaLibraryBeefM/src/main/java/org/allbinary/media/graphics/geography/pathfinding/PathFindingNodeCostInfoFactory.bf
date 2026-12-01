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

    public class PathFindingNodeCostInfoFactory : PathFindingNodeCostInfoFactoryBase
    {
        public PathFindingNodeCostInfo[][] pathFindingNodeCostInfoAdjacencyList;
    

        public this(int32 max)
        {
        this.pathFindingNodeCostInfoAdjacencyList = JR.newArray2<PathFindingNodeCostInfo>(max, max);
        }
    

        public override void create(BasicGeographicMap geographicMapInterface, GeographicMapCellPosition goingToGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition, int64 costFromStart, int64 costToEnd)
        {
        this.getInstance(goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd);
        }
    

        public virtual PathFindingNodeCostInfo getInstance(GeographicMapCellPosition goingToGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition, int64 costFromStart, int64 costToEnd)
        {
        PathFindingNodeCostInfo pathFindingNodeCostInfo = this.getInstance(goingToGeographicMapCellPosition, geographicMapCellPosition);
        if (pathFindingNodeCostInfo == null)
        {
            pathFindingNodeCostInfo = new PathFindingNodeCostInfo(costFromStart, costToEnd);
            pathFindingNodeCostInfo.setCalculatedTotalCost();
            this.pathFindingNodeCostInfoAdjacencyList[geographicMapCellPosition.getId()][goingToGeographicMapCellPosition.getId()] = pathFindingNodeCostInfo;
        }
        else
        {
            pathFindingNodeCostInfo.setCostFromStart(costFromStart);
            pathFindingNodeCostInfo.setCostToEnd(costToEnd);
            pathFindingNodeCostInfo.setCalculatedTotalCost();
        }
        return pathFindingNodeCostInfo;
        }
    

        public virtual PathFindingNodeCostInfo getInstance(GeographicMapCellPosition goingToFromGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition)
        {
        return this.pathFindingNodeCostInfoAdjacencyList[geographicMapCellPosition.getId()][goingToFromGeographicMapCellPosition.getId()];
        }
    

        public override int64 getTotalCost(BasicGeographicMap geographicMapInterface, GeographicMapCellPosition comingFromGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition)
        {
        return this.getInstance(comingFromGeographicMapCellPosition, geographicMapCellPosition).totalCostP;
        }
    }
}

