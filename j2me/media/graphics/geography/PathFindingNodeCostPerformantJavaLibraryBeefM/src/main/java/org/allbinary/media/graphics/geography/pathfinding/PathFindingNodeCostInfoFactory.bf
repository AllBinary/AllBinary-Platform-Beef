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
    

        public this(int32 max)
        {
        }
    

        public override void create(BasicGeographicMap geographicMapInterface, GeographicMapCellPosition goingToGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition, int64 costFromStart, int64 costToEnd)
        {
        }
    

        public override int64 getTotalCost(BasicGeographicMap geographicMapInterface, GeographicMapCellPosition comingFromGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition)
        {
        GeographicMapCellType geographicMapCellType = geographicMapInterface.getCellTypeAt(comingFromGeographicMapCellPosition);
        GeographicMapCellType geographicMapCellType2 = geographicMapInterface.getCellTypeAt(geographicMapCellPosition);
        RaceTrackGeographicMapCellType raceTrackGeographicMapCellType = ((RaceTrackGeographicMapCellType)(Object)(geographicMapCellType));
        RaceTrackGeographicMapCellType raceTrackGeographicMapCellType2 = ((RaceTrackGeographicMapCellType)(Object)(geographicMapCellType2));
        return (((int64)(raceTrackGeographicMapCellType.getTravelCost()))) + raceTrackGeographicMapCellType2.getTravelCost();
        }
    }
}

