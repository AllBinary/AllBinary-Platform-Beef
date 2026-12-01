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

    public class SimpleGeographicMapCellPositionFactory : GeographicMapCellPositionFactoryInterface
    {
        public static GeographicMapCellPosition NULL_GEOGRAPHIC_MAP_CELL_POSITION;

        static this()
        {
            SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION = new GeographicMapCellPosition(-1, -1, -1, -1, -1, -1);
        }

        public this()
        {
        }
    

        public virtual GeographicMapCellPosition getInstance(BasicGeographicMap geographicMapInterface, int32 i_column, int32 i_row, int32 columns, int32 rows, int32 width, int32 height)
        {
        return new GeographicMapCellPosition(i_column, i_row, columns, rows, width, height);
        }
    }
}

