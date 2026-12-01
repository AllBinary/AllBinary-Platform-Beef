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

    public class TiledLayerFactory
    {

        public this()
        {
        }
    

        public virtual TiledLayer getInstance(RaceTrackData raceTrackData)
        {
        int32[][] mapArray = raceTrackData.getMapArray();
        return new TiledLayer(((int32)mapArray[0].Count), ((int32)mapArray.Count), raceTrackData.getTileSetImage(), raceTrackData.getCellWidth(), raceTrackData.getCellHeight());
        }
    

        public virtual TiledLayer getMiniInstance(RaceTrackData raceTrackData)
        {
        int32[][] mapArray = raceTrackData.getMapArray();
        return new TiledLayer(((int32)mapArray[0].Count), ((int32)mapArray.Count), raceTrackData.getMiniTileSetImage(), raceTrackData.getMiniCellWidth(), raceTrackData.getMiniCellHeight());
        }
    }
}

