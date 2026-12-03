// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class GeographicMapTopViewLayerBehavior : TopViewGameLayerBehavior
    {
    

        public this(int32 maxGravityActionIndex) : base(maxGravityActionIndex)
        {
        
        }
    

        public virtual GeographicMapCellPosition getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer, int32 x, int32 y)
        {
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
    

        public virtual GeographicMapCellPosition getGeographicMapCellPositionIfNotSolidBlockOrOffMap(BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition, VelocityProperties velocityProperties, AllBinaryLayer layer)
        {
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
    

        public virtual GeographicMapCellPosition getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, BasicArrayList geographicMapCellPositionList, VelocityProperties velocityProperties, AllBinaryLayer layer)
        {
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
    

        public virtual void gravity(VelocityProperties velocityProperties, BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition)
        {
        }
    

        public virtual void left(BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer)
        {
        }
    

        public virtual bool move(BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer, int32 x, int32 y)
        {
        return false;
        }
    

        public virtual void moveAndLand(BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition, VelocityProperties velocityProperties, AllBinaryLayer layer, int32 x, int32 y)
        {
        }
    

        public virtual void right(BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer)
        {
        }
    

        public virtual bool hasSolidBlock(BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray)
        {
        int32 size = ((int32)geographicMapInterfaceArray.Count);
        BasicTopViewGeographicMapCellTypeFactory basicTopViewGeographicMapCellTypeFactory = null;
        for (int32 index = 0; index < size; index++)
        {
            basicTopViewGeographicMapCellTypeFactory = ((BasicTopViewGeographicMapCellTypeFactory)(Object)(geographicMapInterfaceArray[index].getGeographicMapCellTypeFactory()));
            if (basicTopViewGeographicMapCellTypeFactory.BLOCK_CELL_TYPE.isType(geographicMapCellTypeArray[index]))
            {
                return true;
            }
        }
        return false;
        }
    

        public virtual bool isOffMap(BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray)
        {
        int32 size = ((int32)geographicMapInterfaceArray.Count);
        BasicTopViewGeographicMapCellTypeFactory basicTopViewGeographicMapCellTypeFactory = null;
        for (int32 index = 0; index < size; index++)
        {
            basicTopViewGeographicMapCellTypeFactory = ((BasicTopViewGeographicMapCellTypeFactory)(Object)(geographicMapInterfaceArray[index].getGeographicMapCellTypeFactory()));
            if (basicTopViewGeographicMapCellTypeFactory.OFF_MAP_CELL_TYPE.isType(geographicMapCellTypeArray[index]))
            {
                return true;
            }
        }
        return false;
        }
    }
}

