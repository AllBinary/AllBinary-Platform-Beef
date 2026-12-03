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

    public class BasePathFinderGraphVisitor : PathFinderGraphVisitorBase
    {
        public BasicGeographicMap geographicMapInterface;
        public int32 edgeMinimum;
        public int32 minPathWeight;
        public int32 maxPathWeight;
    

        public this(BasicGeographicMap geographicMapInterface, int32 edgeMinimum, int32 minPathWeight, int32 maxPathWeight)
        {
        this.geographicMapInterface = geographicMapInterface;
        this.edgeMinimum = edgeMinimum;
        this.minPathWeight = minPathWeight;
        this.maxPathWeight = maxPathWeight;
        }
    

        public override void visit(Object graph, BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList)
        {
        }
    

        public override void fixPath(BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList, BasicArrayList pathList)
        {
        PathFindingNode startPathFindingNode = null;
        for (int32 index = startPathFindingNodeList.size() - 1; index >= 0; index--)
        {
            startPathFindingNode = ((PathFindingNode)(Object)(startPathFindingNodeList.get(index)));
            pathList.remove(startPathFindingNode.geographicMapCellPosition);
            pathList.addAt(0, startPathFindingNode.geographicMapCellPosition);
        }
        }
    

        public override bool isValid(Object graphPath)
        {
        return false;
        }
    

        public override String getInvalidReason(Object graphPath)
        {
        return StringUtil.getInstance().EMPTY_STRING;
        }
    }
}

