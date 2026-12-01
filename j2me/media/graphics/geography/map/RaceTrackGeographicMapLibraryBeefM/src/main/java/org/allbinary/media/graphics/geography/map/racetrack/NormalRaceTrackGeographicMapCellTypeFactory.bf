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

    public class NormalRaceTrackGeographicMapCellTypeFactory : RaceTrackGeographicMapCellTypeFactory
    {
        public static NormalRaceTrackGeographicMapCellTypeFactory instanceC;

        static this()
        {
            NormalRaceTrackGeographicMapCellTypeFactory.instanceC = new NormalRaceTrackGeographicMapCellTypeFactory();
        }
    

        public static NormalRaceTrackGeographicMapCellTypeFactory getInstance()
        {
        return NormalRaceTrackGeographicMapCellTypeFactory.instanceC;
        }
    

        public this()
        {
        this.EMPTY_CELL_TYPE = EmptyRaceRaceTrackGeographicMapCellTypeFactory.getInstance().EMPTY_CELL_TYPE;
        this.EASY_CELL_TYPE = this.EMPTY_CELL_TYPE;
        this.FINISH_LINE_ROAD_CELL_TYPE = this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE;
        }
    }
}

