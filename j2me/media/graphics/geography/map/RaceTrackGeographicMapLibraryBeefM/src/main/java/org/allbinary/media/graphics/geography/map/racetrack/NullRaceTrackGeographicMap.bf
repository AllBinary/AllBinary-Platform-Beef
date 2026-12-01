// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

    public class NullRaceTrackGeographicMap : RaceTrackGeographicMapInterface
    {
        public static NullRaceTrackGeographicMap NULL_RACE_TRACK_GEOGRAPHIC_MAP;

        static this()
        {
            NullRaceTrackGeographicMap.NULL_RACE_TRACK_GEOGRAPHIC_MAP = new NullRaceTrackGeographicMap();
        }

        public this()
        {
        }
    

        public virtual Object getId()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual String getName()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void reset()
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual AllBinaryTiledLayer getAllBinaryTiledLayer()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual bool getCellPositionsAt(Layer layer, GeographicMapCellPosition[][] currentCellPositionArray, GeographicMapCellPosition[][] cellPositionArray)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual GeographicMapCellPosition getCellPositionAtXY(int32 x, int32 y)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual GeographicMapCellPosition getCellPositionAtXYNoThrow(int32 x, int32 y)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual int32 getCellTypeFromMapCellTypeInt(int32 cellTypeId)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual GeographicMapCellType getCellTypeAtXY(int32 x, int32 y)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual GeographicMapCellType getCellTypeAt(GeographicMapCellPosition geographicMapCellPosition)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual BasicGeographicMapCellPositionFactory getGeographicMapCellPositionFactory()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual GeographicMapCellPositionFactoryInterface getGeographicMapCellPositionFactoryInterface()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual BasicColor getForegroundBasicColor()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual BasicColor getBackgroundBasicColor()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual RaceTrackInfo getRaceTrackInfo()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void setRaceTrackInfo(RaceTrackInfo aRaceTrackInfo)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual RaceTrackData getRaceTrackData()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void setRaceTrackData(RaceTrackData raceTrackData)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    }
}

