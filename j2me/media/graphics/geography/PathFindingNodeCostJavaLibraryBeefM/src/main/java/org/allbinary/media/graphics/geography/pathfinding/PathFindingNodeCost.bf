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

    public class PathFindingNodeCost : PathFindingNode, Comparable
    {
        public CommonSeps commonSeps;
        public PathFindingNodeCostInfo pathFindingNodeCostInfoP;
        public static PathFindingNodeCost[][] NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY;

        static this()
        {
            PathFindingNodeCost.NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY = JR.newArray2<PathFindingNodeCost>(0, 0);
        }

        public void jfields_PathFindingNodeCost()
        {
            this.commonSeps = CommonSeps.getInstance();
        }
    

        public this(Object parent, GeographicMapCellPosition geographicMapCellPosition, PathFindingNodeCostInfo pathFindingNodeCostInfo) : base(parent, geographicMapCellPosition)
        {
            this.jfields_PathFindingNodeCost();
        
        this.pathFindingNodeCostInfoP = pathFindingNodeCostInfo;
        if (this.geographicMapCellPosition == null)
        {
            { JR.Throw(new JException("No GeographicMapCellPosition")); return; }
        }
        if (this.getPathFindingNodeCostInfo() == null)
        {
            { JR.Throw(new JException("No PathFindingNodeCostInfo")); return; }
        }
        }
    

        public virtual PathFindingNodeCostInfo getPathFindingNodeCostInfo()
        {
        return this.pathFindingNodeCostInfoP;
        }
    

        public virtual void setPathFindingNodeCostInfo(PathFindingNodeCostInfo pathFindingNodeCostInfo)
        {
        this.pathFindingNodeCostInfoP = pathFindingNodeCostInfo;
        }
    

        public virtual int32 compareTo(PathFindingNodeCost pathFindingNodeCost)
        {
        return this.pathFindingNodeCostInfoP.compareTo(pathFindingNodeCost.pathFindingNodeCostInfoP);
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(JR.getClass(this));
        stringBuffer.append_(CommonLabels.getInstance().COLON_SEP);
        stringBuffer.append_(JR.toString(this.getPathFindingNodeCostInfo()));
        stringBuffer.append_(" Path: ");
        stringBuffer.append_(JR.toString(this.geographicMapCellPosition));
        PathFindingNode pathFindingNode = ((PathFindingNode)(Object)(this.parent));
        while (pathFindingNode != null)
        {
            stringBuffer.append_(JR.toString(pathFindingNode.geographicMapCellPosition));
            stringBuffer.append_(this.commonSeps.SPACE);
            pathFindingNode = ((PathFindingNode)(Object)(pathFindingNode.parent));
        }
        return JR.toString(stringBuffer);
        }
    }
}

