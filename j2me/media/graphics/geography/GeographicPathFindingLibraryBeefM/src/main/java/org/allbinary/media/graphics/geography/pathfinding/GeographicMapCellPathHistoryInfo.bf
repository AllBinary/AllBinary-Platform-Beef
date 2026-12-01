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

    public class GeographicMapCellPathHistoryInfo
    {
        public GeographicMapCellPosition previousGeographicMapCellPosition;
        public GeographicMapCellPosition previousOnPathGeographicMapCellPosition;
        public GeographicMapCellPosition nextUnvisitedOnPathGeographicMapCellPosition;
        public GeographicMapCellPosition nextOnPathGeographicMapCellPosition;
        public GeographicMapCellPosition nextChosenOnPathGeographicMapCellPosition;

        public this()
        {
            this.jfields_GeographicMapCellPathHistoryInfo();
        }

        public void jfields_GeographicMapCellPathHistoryInfo()
        {
            this.previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
            this.previousOnPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
            this.nextUnvisitedOnPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
            this.nextOnPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
            this.nextChosenOnPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
    

        public virtual GeographicMapCellPosition getPreviousGeographicMapCellPosition()
        {
        return this.previousGeographicMapCellPosition;
        }
    

        public virtual void setPreviousGeographicMapCellPosition(GeographicMapCellPosition previousGeographicMapCellPosition)
        {
        this.previousGeographicMapCellPosition = previousGeographicMapCellPosition;
        }
    

        public virtual GeographicMapCellPosition getPreviousOnPathGeographicMapCellPosition()
        {
        return this.previousOnPathGeographicMapCellPosition;
        }
    

        public virtual void setPreviousOnPathGeographicMapCellPosition(GeographicMapCellPosition previousOnPathGeographicMapCellPosition)
        {
        this.previousOnPathGeographicMapCellPosition = previousOnPathGeographicMapCellPosition;
        }
    

        public virtual GeographicMapCellPosition getNextUnvisitedOnPathGeographicMapCellPosition()
        {
        return this.nextUnvisitedOnPathGeographicMapCellPosition;
        }
    

        public virtual void setNextUnvisitedOnPathGeographicMapCellPosition(GeographicMapCellPosition nextUnvisitedOnPathGeographicMapCellPosition)
        {
        this.nextUnvisitedOnPathGeographicMapCellPosition = nextUnvisitedOnPathGeographicMapCellPosition;
        }
    

        public virtual GeographicMapCellPosition getNextOnPathGeographicMapCellPosition()
        {
        return this.nextOnPathGeographicMapCellPosition;
        }
    

        public virtual void setNextOnPathGeographicMapCellPosition(GeographicMapCellPosition nextOnPathGeographicMapCellPosition)
        {
        this.nextOnPathGeographicMapCellPosition = nextOnPathGeographicMapCellPosition;
        }
    

        public virtual GeographicMapCellPosition getNextChosenOnPathGeographicMapCellPosition()
        {
        return this.nextChosenOnPathGeographicMapCellPosition;
        }
    

        public virtual void setNextChosenOnPathGeographicMapCellPosition(GeographicMapCellPosition nextChosenOnPathGeographicMapCellPosition)
        {
        this.nextChosenOnPathGeographicMapCellPosition = nextChosenOnPathGeographicMapCellPosition;
        }
    }
}

