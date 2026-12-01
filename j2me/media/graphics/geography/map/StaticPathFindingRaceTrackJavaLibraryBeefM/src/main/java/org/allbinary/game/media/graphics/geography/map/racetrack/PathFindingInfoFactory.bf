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
        public static PathFindingInfoFactory instance;

        static this()
        {
            PathFindingInfoFactory.instance = new PathFindingInfoFactory();
        }
    

        public static PathFindingInfoFactory getInstance()
        {
        return PathFindingInfoFactory.instance;
        }
    

        public this()
        {
        }
    

        public override PathFindingInfo getInstancePathFindingInfo(BasicGeographicMap geographicMapInterface, int32[][] graphArray)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        PreLogUtil.put(commonStrings.START, this, commonStrings.GET_INSTANCE);
        PathFindingInfo pathFindingInfo = new PathFindingInfo(new PathFindingNodeCostInfoFactoryBase(), new BasicArrayListS(1), new BasicArrayListS(1));
        RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance().init();
        this.init(geographicMapInterface, pathFindingInfo, graphArray);
        return pathFindingInfo;
        }
    }
}

