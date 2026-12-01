// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2006 AllBinary 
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

    public class GeologicalGeographicMapCellPosition : GeographicMapCellPosition
    {
        public GeologicalResource geologicalResource;
    

        public this(int32 column, int32 row, int32 columns, int32 rows, int32 width, int32 height, GeologicalResource geologicalResource) : base(column, row, columns, rows, width, height)
        {
        
        this.geologicalResource = geologicalResource;
        }
    

        public virtual GeologicalResource getGeologicalResource()
        {
        return this.geologicalResource;
        }
    }
}

