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

    public class TopViewCharacterBehavior
    {

        public this()
        {
        }
    

        public virtual void terrainEvent(AllBinaryLayer layer, Direction direction, int32 x, int32 y, BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellPosition geographicMapCellPosition)
        {
        }
    

        public virtual void terrainMove(AllBinaryLayer layer, BasicGeographicMap[] geographicMapInterfaceArray, int32 x, int32 y)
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
    }
}

