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

    public class SimpleGeographicMap
    {
        public CommonStrings commonStrings;
        public Object id;
        public String name;
        public int32[] cellTypeIdToGeographicMapCellType;
        public AllBinaryTiledLayer tiledLayer;
        public BasicColor foregroundBasicColor;
        public BasicColor backgroundBasicColor;
        public GeographicMapCellTypeFactory geographicMapCellTypeFactory;

        public void jfields_SimpleGeographicMap()
        {
            this.commonStrings = CommonStrings.getInstance();
            this.foregroundBasicColor = BasicColorFactory.getInstance().NULL_COLOR;
            this.backgroundBasicColor = BasicColorFactory.getInstance().NULL_COLOR;
            this.geographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance();
        }
    

        public this(Object id, String name, int32[] cellTypeIdToGeographicMapCellType, AllBinaryTiledLayer tiledLayer, BasicColor foregroundBasicColor, BasicColor backgroundBasicColor)
        {
            this.jfields_SimpleGeographicMap();
        this.id = id;
        this.name = name;
        this.cellTypeIdToGeographicMapCellType = cellTypeIdToGeographicMapCellType;
        this.tiledLayer = tiledLayer;
        this.setBackgroundBasicColor(backgroundBasicColor);
        this.setForegroundBasicColor(foregroundBasicColor);
        }
    

        public virtual Object getId()
        {
        return this.id;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual void reset()
        {
        }
    

        public virtual AllBinaryTiledLayer getAllBinaryTiledLayer()
        {
        return this.tiledLayer;
        }
    

        public virtual GeographicMapCellType getCellTypeAt(GeographicMapCellPosition cellPosition)
        {
        int32 i_column = cellPosition.getColumn();
        int32 i_row = cellPosition.getRow();
        int32 cellTypeId = this.tiledLayer.getCell(i_column, i_row);
        if (cellTypeId < 0)
        {
            cellTypeId = this.tiledLayer.getAnimatedTile(cellTypeId);
        }
        return this.geographicMapCellTypeFactory.get(this.cellTypeIdToGeographicMapCellType[cellTypeId]);
        }
    

        public virtual int32 getCellTypeFromMapCellTypeInt(int32 cellTypeId)
        {
        return this.cellTypeIdToGeographicMapCellType[cellTypeId];
        }
    

        public virtual BasicColor getForegroundBasicColor()
        {
        return this.foregroundBasicColor;
        }
    

        public void setForegroundBasicColor(BasicColor foregroundBasicColor)
        {
        this.foregroundBasicColor = foregroundBasicColor;
        }
    

        public virtual BasicColor getBackgroundBasicColor()
        {
        return this.backgroundBasicColor;
        }
    

        public void setBackgroundBasicColor(BasicColor backgroundBasicColor)
        {
        this.backgroundBasicColor = backgroundBasicColor;
        }
    }
}

