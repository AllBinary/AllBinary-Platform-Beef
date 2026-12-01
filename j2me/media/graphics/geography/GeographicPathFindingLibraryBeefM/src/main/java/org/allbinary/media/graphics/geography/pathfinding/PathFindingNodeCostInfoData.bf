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

    public class PathFindingNodeCostInfoData
    {
        public int32 MAX_TOTAL_COST;
        public int32 MAX_NODE_COST;
        public static PathFindingNodeCostInfoData instance;

        static this()
        {
            PathFindingNodeCostInfoData.instance = new PathFindingNodeCostInfoData();
        }

        public void jfields_PathFindingNodeCostInfoData()
        {
            this.MAX_TOTAL_COST = JInteger.MAX_VALUE;
            this.MAX_NODE_COST = JInteger.MAX_VALUE / 10000;
        }
    

        public static PathFindingNodeCostInfoData getInstance()
        {
        return PathFindingNodeCostInfoData.instance;
        }
    

        public this()
        {
            this.jfields_PathFindingNodeCostInfoData();
        }
    }
}

