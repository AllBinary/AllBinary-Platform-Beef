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

    public class RaceTrackRoadsGeographicMapCellHistoryFactory
    {
        public static GeographicMapCellHistory geographicMapCellHistory;

        static this()
        {
            RaceTrackRoadsGeographicMapCellHistoryFactory.geographicMapCellHistory = new GeographicMapCellHistory();
        }
    

        public this()
        {
        }
    

        public static GeographicMapCellHistory getInstance()
        {
        return RaceTrackRoadsGeographicMapCellHistoryFactory.geographicMapCellHistory;
        }
    }
}

