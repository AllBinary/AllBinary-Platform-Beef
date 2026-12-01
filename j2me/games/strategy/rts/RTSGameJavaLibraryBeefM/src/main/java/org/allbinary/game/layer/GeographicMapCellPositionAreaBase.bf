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

    public class GeographicMapCellPositionAreaBase : GeographicMapCellPositionAreaInterface
    {
        public static GeographicMapCellPositionAreaBase NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE;

        static this()
        {
            GeographicMapCellPositionAreaBase.NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE = new GeographicMapCellPositionAreaBase();
        }

        public this()
        {
        }
    

        public virtual GeographicMapCellPosition getNextSurroundingGeographicMapCellPosition()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual BasicArrayList getOccupyingGeographicMapCellPositionList()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual BasicArrayList getSurroundingGeographicMapCellPositionList()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void update(BasicGeographicMap geographicMapInterface)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    }
}

