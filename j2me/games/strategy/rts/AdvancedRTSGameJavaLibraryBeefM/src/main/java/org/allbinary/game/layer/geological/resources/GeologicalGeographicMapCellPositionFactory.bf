// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2002 AllBinary 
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

    public class GeologicalGeographicMapCellPositionFactory : GeographicMapCellPositionFactoryInterface
    {
        public int32[] resourcePerMapCellType;
    

        public this(int32[] resourcePerMapCellType)
        {
        this.resourcePerMapCellType = resourcePerMapCellType;
        }
    

        public virtual GeographicMapCellPosition getInstance(BasicGeographicMap geographicMapInterface, int32 i_column, int32 i_row, int32 columns, int32 rows, int32 width, int32 height)
        {
        AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        int32 resources = this.resourcePerMapCellType[tiledLayer.getCell(i_column, i_row)] + MyRandomFactory.getInstance().getAbsoluteNextInt(1000);
        return new GeologicalGeographicMapCellPosition(i_column, i_row, columns, rows, width, height, new GeologicalResource(resources));
        }
    }
}

