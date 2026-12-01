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

    public class MultiGeographicMapBehavior
    {

        public this()
        {
        }
    

        public virtual GeographicMapCellType[] getCellTypeAt(BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition)
        {
        int32 size = ((int32)geographicMapInterfaceArray.Count);
        GeographicMapCellType cellType = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE;
        for (int32 index = size; (--index) >= 0; )
        {
            cellType = geographicMapInterfaceArray[index].getCellTypeAt(geographicMapCellPosition);
            geographicMapCellTypeArray[index] = cellType;
        }
        return geographicMapCellTypeArray;
        }
    }
}

