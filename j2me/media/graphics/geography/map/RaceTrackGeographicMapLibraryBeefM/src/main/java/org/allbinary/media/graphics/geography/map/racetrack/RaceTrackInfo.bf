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

    public class RaceTrackInfo
    {
        public Object id;
        public String name;
        public RaceTrackFrictionProperties raceTrackFrictionProperties;
        public BasicColor foregroundBasicColor;
        public BasicColor backgroundBasicColor;
        public int32 qualifyTime;
        public int32 worstContinuePosition;
        public int32 totalLaps;
    

        public this(Object id, String name, RaceTrackFrictionProperties raceTrackFrictionProperties, BasicColor foregroundBasicColor, BasicColor backgroundBasicColor, int32 qualifyTime, int32 worstContinuePosition, int32 totalLaps)
        {
        this.id = id;
        this.name = name;
        this.raceTrackFrictionProperties = raceTrackFrictionProperties;
        this.backgroundBasicColor = backgroundBasicColor;
        this.foregroundBasicColor = foregroundBasicColor;
        this.qualifyTime = qualifyTime;
        this.worstContinuePosition = worstContinuePosition;
        this.totalLaps = totalLaps;
        }
    

        public virtual Object getId()
        {
        return this.id;
        }
    

        public void setId(Object id)
        {
        this.id = id;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual void setName(String name)
        {
        this.name = name;
        }
    

        public virtual int32 getQualifyTime()
        {
        return this.qualifyTime;
        }
    

        public virtual void setQualifyTime(int32 qualifyTime)
        {
        this.qualifyTime = qualifyTime;
        }
    

        public virtual int32 getWorstContinuePosition()
        {
        return this.worstContinuePosition;
        }
    

        public virtual void setWorstContinuePosition(int32 worstContinuePosition)
        {
        this.worstContinuePosition = worstContinuePosition;
        }
    

        public virtual int32 getTotalLaps()
        {
        return this.totalLaps;
        }
    

        public virtual void setTotalLaps(int32 totalLaps)
        {
        this.totalLaps = totalLaps;
        }
    

        public virtual BasicColor getForegroundBasicColor()
        {
        return this.foregroundBasicColor;
        }
    

        public virtual void setForegroundBasicColor(BasicColor foregroundBasicColor)
        {
        this.foregroundBasicColor = foregroundBasicColor;
        }
    

        public virtual BasicColor getBackgroundBasicColor()
        {
        return this.backgroundBasicColor;
        }
    

        public virtual void setBackgroundBasicColor(BasicColor backgroundBasicColor)
        {
        this.backgroundBasicColor = backgroundBasicColor;
        }
    

        public virtual RaceTrackFrictionProperties getRaceTrackFrictionProperties()
        {
        return this.raceTrackFrictionProperties;
        }
    

        public virtual void setRaceTrackFrictionProperties(RaceTrackFrictionProperties raceTrackFrictionProperties)
        {
        this.raceTrackFrictionProperties = raceTrackFrictionProperties;
        }
    }
}

