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

    public class BasicPlatormGeographicMapCellTypeFactory : GeographicMapCellTypeFactory
    {
        public EnumerationUtil enumerationUtil;
        public BasicPlatormGeographicMapCellType BLOCK_CELL_TYPE;
        public BasicPlatormGeographicMapCellType JUMP_THRU_CELL_TYPE;
        public BasicPlatormGeographicMapCellType LADDER_CELL_TYPE;
        public int32 maxTileId;

        public void jfields_BasicPlatormGeographicMapCellTypeFactory()
        {
            this.enumerationUtil = EnumerationUtil.getInstance();
        }
    

        public this(ABHashtable tileTypeToTileIdsMap, int32 maxTileId)
        {
            this.jfields_BasicPlatormGeographicMapCellTypeFactory();
        CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(commonStrings.START, this, commonStrings.INIT);
        this.maxTileId = maxTileId;
        JR.ignore(new GeographicMapCellType(0, 0));
        BasicPlatormGeographicMapCellType BLOCK_CELL_TYPE = BasicPlatormGeographicMapCellType.createType(1);
        BasicPlatormGeographicMapCellType JUMP_THRU_CELL_TYPE = BLOCK_CELL_TYPE;
        BasicPlatormGeographicMapCellType LADDER_CELL_TYPE = BLOCK_CELL_TYPE;
        String PLATFORM = "Platform";
        String JUMP_TRHU = "JumpThru";
        String LADDER = "Ladder";
        Enumeration enumeration = tileTypeToTileIdsMap.keys();
        BasicArrayList idsWithTypeList = null;
        String key = null;
        BasicPlatormGeographicMapCellType basicPlatormGeographicMapCellType = null;
        while (this.enumerationUtil.hasMoreElements(enumeration))
        {
            key = ((String)(Object)(this.enumerationUtil.nextElement(enumeration)));
            this.logUtil.putF(key, this, commonStrings.INIT);
            idsWithTypeList = ((BasicArrayList)(Object)(tileTypeToTileIdsMap.get(key)));
            basicPlatormGeographicMapCellType = new BasicPlatormGeographicMapCellType(idsWithTypeList);
            if (JString.equals(key, PLATFORM))
            {
                BLOCK_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
            if (JString.equals(key, JUMP_TRHU))
            {
                JUMP_THRU_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
            if (JString.equals(key, LADDER))
            {
                LADDER_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
        }
        this.BLOCK_CELL_TYPE = BLOCK_CELL_TYPE;
        this.JUMP_THRU_CELL_TYPE = JUMP_THRU_CELL_TYPE;
        this.LADDER_CELL_TYPE = LADDER_CELL_TYPE;
        JR.ignore(new GeographicMapCellType(this.maxTileId - 1, 0));
        JR.ignore(new GeographicMapCellType(this.maxTileId - 2, 0));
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
        return 0;
        }
    

        public override bool isPath(GeographicMapCellType cellType)
        {
        if (cellType.getType() == 0)
        {
            return true;
        }
        return false;
        }
    }
}

