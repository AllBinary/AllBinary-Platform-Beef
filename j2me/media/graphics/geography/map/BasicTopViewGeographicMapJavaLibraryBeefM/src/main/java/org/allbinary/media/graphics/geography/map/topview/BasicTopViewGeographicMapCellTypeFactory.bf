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

    public class BasicTopViewGeographicMapCellTypeFactory : GeographicMapCellTypeFactory
    {
        public BasicTopViewGeographicMapCellType BLOCK_CELL_TYPE;
        public BasicTopViewGeographicMapCellType OFF_MAP_CELL_TYPE;
        public BasicTopViewGeographicMapCellType FLOOR_CELL_TYPE;
        public BasicTopViewGeographicMapCellType DOOR_CELL_TYPE;
        public BasicTopViewGeographicMapCellType STAIRS_UP_CELL_TYPE;
        public BasicTopViewGeographicMapCellType STAIRS_DOWN_CELL_TYPE;
        public BasicTopViewGeographicMapCellType OTHER_CELL_TYPE;
        public int32 maxTileId;
    

        public this(ABHashtable tileTypeToTileIdsMap, int32 maxTileId)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(commonStrings.START, this, commonStrings.CONSTRUCTOR);
        this.maxTileId = maxTileId;
        BasicTopViewGeographicMapStrings basicTopViewGeographicMapStrings = BasicTopViewGeographicMapStrings.getInstance();
        GeographicMapCellTypeFactory geographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance();
        GeographicMapCellType[] geographicMapCellTypeArray = geographicMapCellTypeFactory.getGeographicMapCellTypeArray();
        int32 type = 0;
        if (geographicMapCellTypeArray[type] == null)
        {
            JR.ignore(new RaceTrackGeographicMapCellType(CommonStrings.getInstance().UNKNOWN, type, 999, 0));
        }
        else
        {
        }
        BasicTopViewGeographicMapCellType BLOCK_CELL_TYPE = BasicTopViewGeographicMapCellType.createType(basicTopViewGeographicMapStrings.DEFAULT, 1, 1);
        BasicTopViewGeographicMapCellType OFF_MAP_CELL_TYPE = BLOCK_CELL_TYPE;
        BasicTopViewGeographicMapCellType FLOOR_CELL_TYPE = BLOCK_CELL_TYPE;
        BasicTopViewGeographicMapCellType DOOR_CELL_TYPE = BLOCK_CELL_TYPE;
        BasicTopViewGeographicMapCellType STAIRS_UP_CELL_TYPE = BLOCK_CELL_TYPE;
        BasicTopViewGeographicMapCellType STAIRS_DOWN_CELL_TYPE = BLOCK_CELL_TYPE;
        BasicTopViewGeographicMapCellType OTHER_CELL_TYPE = BLOCK_CELL_TYPE;
        Object[] keyArray = HashtableUtil.getInstance().getKeysAsArray(tileTypeToTileIdsMap);
        int32 size = ((int32)keyArray.Count);
        BasicArrayList idsWithTypeList = null;
        String key = null;
        BasicTopViewGeographicMapCellType basicPlatormGeographicMapCellType = null;
        for (int32 index = 0; index < size; index++)
        {
            key = ((String)(Object)(keyArray[index]));
            idsWithTypeList = ((BasicArrayList)(Object)(tileTypeToTileIdsMap.get(key)));
            if (JString.equals(key, basicTopViewGeographicMapStrings.WALL))
            {
                basicPlatormGeographicMapCellType = new BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.WALL, idsWithTypeList, 1000);
                BLOCK_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
            else if (JString.equals(key, basicTopViewGeographicMapStrings.OFF_MAP))
            {
                basicPlatormGeographicMapCellType = new BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.OFF_MAP, idsWithTypeList, 1001);
                OFF_MAP_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
            else if (JString.equals(key, basicTopViewGeographicMapStrings.FLOOR))
            {
                basicPlatormGeographicMapCellType = new BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.FLOOR, idsWithTypeList, 1);
                FLOOR_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
            else if (JString.equals(key, basicTopViewGeographicMapStrings.DOOR))
            {
                basicPlatormGeographicMapCellType = new BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.DOOR, idsWithTypeList, 1);
                DOOR_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
            else if (JString.equals(key, basicTopViewGeographicMapStrings.STAIRS_UP))
            {
                basicPlatormGeographicMapCellType = new BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.STAIRS_UP, idsWithTypeList, 1);
                STAIRS_UP_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
            else if (JString.equals(key, basicTopViewGeographicMapStrings.STAIRS_DOWN))
            {
                basicPlatormGeographicMapCellType = new BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.STAIRS_DOWN, idsWithTypeList, 1);
                STAIRS_DOWN_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
            else if (JString.equals(key, basicTopViewGeographicMapStrings.OTHER))
            {
                basicPlatormGeographicMapCellType = new BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.OTHER, idsWithTypeList, 1);
                OTHER_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
        }
        this.BLOCK_CELL_TYPE = BLOCK_CELL_TYPE;
        this.OFF_MAP_CELL_TYPE = OFF_MAP_CELL_TYPE;
        this.FLOOR_CELL_TYPE = FLOOR_CELL_TYPE;
        this.DOOR_CELL_TYPE = DOOR_CELL_TYPE;
        this.STAIRS_UP_CELL_TYPE = STAIRS_UP_CELL_TYPE;
        this.STAIRS_DOWN_CELL_TYPE = STAIRS_DOWN_CELL_TYPE;
        this.OTHER_CELL_TYPE = OTHER_CELL_TYPE;
        type = this.maxTileId - 1;
        if (geographicMapCellTypeArray[type] == null)
        {
            JR.ignore(new RaceTrackGeographicMapCellType(commonStrings.START, type, 1, 0));
        }
        else
        {
        }
        type = this.maxTileId - 2;
        if (geographicMapCellTypeArray[type] == null)
        {
            JR.ignore(new RaceTrackGeographicMapCellType(commonStrings.START, type, 1, 0));
        }
        else
        {
        }
        }
    

        public override int32 getStartType()
        {
        return this.maxTileId - 1;
        }
    

        public override int32 getEndType()
        {
        return this.maxTileId - 2;
        }
    

        public override int32 getEmptyType()
        {
        return this.FLOOR_CELL_TYPE.getTypes()[0];
        }
    

        public override bool isPath(GeographicMapCellType cellType)
        {
        if (this.FLOOR_CELL_TYPE.isType(cellType))
        {
            return true;
        }
        return false;
        }
    

        public override String toString()
        {
        return JR.toString(new StringMaker().append_("key: WALL/BLOCK_CELL_TYPE: ").append_(JR.toString(this.BLOCK_CELL_TYPE)).append_("key: FLOOR_CELL_TYPE: ").append_(JR.toString(this.FLOOR_CELL_TYPE)).append_("key: OTHER_CELL_TYPE: ").append_(JR.toString(this.OTHER_CELL_TYPE)).append_("key: OFF_MAP_CELL_TYPE: ").append_(JR.toString(this.OFF_MAP_CELL_TYPE)).append_("key: DOOR_CELL_TYPE: ").append_(JR.toString(this.DOOR_CELL_TYPE)).append_("key: STAIRS_DOWN_CELL_TYPE: ").append_(JR.toString(this.STAIRS_DOWN_CELL_TYPE)).append_("key: STAIRS_UP_CELL_TYPE: ").append_(JR.toString(this.STAIRS_UP_CELL_TYPE)));
        }
    }
}

