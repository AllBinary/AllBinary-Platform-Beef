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

    public class PathFindingNodeCostInfo : Comparable
    {
        public PathFindingNodeCostInfoData pathFindingNodeCostInfoData;
        public int64 costFromStartP;
        public int64 costToEndP;
        public int64 totalCostP;

        public void jfields_PathFindingNodeCostInfo()
        {
            this.pathFindingNodeCostInfoData = PathFindingNodeCostInfoData.getInstance();
        }
    

        public this(int64 costFromStart, int64 costToGoal)
        {
            this.jfields_PathFindingNodeCostInfo();
        this.costFromStartP = costFromStart;
        this.costToEndP = costToGoal;
        this.setCalculatedTotalCost();
        }
    

        public virtual void setCostToEnd(int64 costToEnd)
        {
        this.costToEndP = costToEnd;
        }
    

        public virtual void setTotalCost(int64 totalCost)
        {
        this.totalCostP = totalCost;
        }
    

        public virtual void setCalculatedTotalCost()
        {
        this.totalCostP = this.costFromStartP + this.costToEndP;
        if (this.totalCostP > this.pathFindingNodeCostInfoData.MAX_NODE_COST)
        {
            { JR.Throw(new JException("Max Cost Exceeded")); return; }
        }
        }
    

        public virtual void setCostFromStart(int64 cost)
        {
        this.costFromStartP = cost;
        }
    

        public virtual void addCostFromStart(int64 cost)
        {
        this.costFromStartP += cost;
        }
    

        public virtual int32 compareTo(PathFindingNodeCostInfo pathFindingNodeCostInfo)
        {
        if (this.totalCostP < pathFindingNodeCostInfo.totalCostP)
        {
            return -1;
        }
        else if (this.totalCostP > pathFindingNodeCostInfo.totalCostP)
        {
            return 1;
        }
        return 0;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(JR.getClass(this));
        stringBuffer.append_(CommonLabels.getInstance().COLON_SEP);
        stringBuffer.append_("CostFromStart: ");
        stringBuffer.appendlong(this.costFromStartP);
        stringBuffer.append_(" CostToEnd: ");
        stringBuffer.appendlong(this.costToEndP);
        stringBuffer.append_(" TotalCost: ");
        stringBuffer.appendlong(this.totalCostP);
        return JR.toString(stringBuffer);
        }
    }
}

