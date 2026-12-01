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

    public class RaceTrackData
    {
        public Image tileSetImage;
        public Image miniTileSetImage;
        public int32 cellWidth;
        public int32 cellHeight;
        public int32 miniCellWidth;
        public int32 miniCellHeight;
        public int32[][] mapArray;
        public int32[] cellTypeIdToGeographicMapCellTypeArray;
        public CellPosition[] NO_OVER_PASSES_ARRAY;
        public CellPosition[] overPassGeographicMapCellPositionArray;
        public Object id;

        public void jfields_RaceTrackData()
        {
            this.tileSetImage = NullImage.NULL_IMAGE;
            this.miniTileSetImage = NullImage.NULL_IMAGE;
            this.cellWidth = 0;
            this.cellHeight = 0;
            this.miniCellWidth = 0;
            this.miniCellHeight = 0;
            this.mapArray = NullUtil.getInstance().NULL_INT_ARRAY_ARRAY;
            this.cellTypeIdToGeographicMapCellTypeArray = NullUtil.getInstance().NULL_INT_ARRAY;
            this.NO_OVER_PASSES_ARRAY = new CellPosition[0];
            this.overPassGeographicMapCellPositionArray = this.NO_OVER_PASSES_ARRAY;
        }
    

        public this(Object id, int32 cellWidth, int32 cellHeight, int32 miniCellWidth, int32 miniCellHeight, int32[] cellTypeIdToGeographicMapCellTypeArray, int32[][] mapArray)
        {
            this.jfields_RaceTrackData();
        this.id = id;
        this.cellWidth = cellWidth;
        this.cellHeight = cellHeight;
        this.miniCellWidth = miniCellWidth;
        this.miniCellHeight = miniCellHeight;
        this.mapArray = mapArray;
        this.cellTypeIdToGeographicMapCellTypeArray = cellTypeIdToGeographicMapCellTypeArray;
        }
    

        public virtual void setMapArray(int32[][] mapArray)
        {
        this.mapArray = mapArray;
        }
    

        public virtual int32[][] getMapArray()
        {
        return this.mapArray;
        }
    

        public virtual void setCellTypeIdToGeographicMapCellTypeArray(int32[] cellTypeIdToGeographicMapCellTypeArray)
        {
        this.cellTypeIdToGeographicMapCellTypeArray = cellTypeIdToGeographicMapCellTypeArray;
        }
    

        public virtual int32[] getCellTypeIdToGeographicMapCellTypeArray()
        {
        return this.cellTypeIdToGeographicMapCellTypeArray;
        }
    

        public void setCellWidth(int32 cellWidth)
        {
        this.cellWidth = cellWidth;
        }
    

        public virtual int32 getCellWidth()
        {
        return this.cellWidth;
        }
    

        public void setCellHeight(int32 cellHeight)
        {
        this.cellHeight = cellHeight;
        }
    

        public virtual int32 getCellHeight()
        {
        return this.cellHeight;
        }
    

        public virtual CellPosition[] getOverPassGeographicMapCellPositionArray()
        {
        return this.overPassGeographicMapCellPositionArray;
        }
    

        public virtual void setOverPassGeographicMapCellPositionArray(CellPosition[] overPassGeographicMapCellPositionArray)
        {
        this.overPassGeographicMapCellPositionArray = overPassGeographicMapCellPositionArray;
        }
    

        public virtual Image getTileSetImage()
        {
        return this.tileSetImage;
        }
    

        public virtual void setTileSetImage(Image tileSetImage)
        {
        this.tileSetImage = tileSetImage;
        }
    

        public virtual Image getMiniTileSetImage()
        {
        return this.miniTileSetImage;
        }
    

        public virtual void setMiniTileSetImage(Image miniTileSetImage)
        {
        this.miniTileSetImage = miniTileSetImage;
        }
    

        public virtual int32 getMiniCellWidth()
        {
        return this.miniCellWidth;
        }
    

        public virtual void setMiniCellWidth(int32 miniCellWidth)
        {
        this.miniCellWidth = miniCellWidth;
        }
    

        public virtual int32 getMiniCellHeight()
        {
        return this.miniCellHeight;
        }
    

        public virtual void setMiniCellHeight(int32 miniCellHeight)
        {
        this.miniCellHeight = miniCellHeight;
        }
    

        public virtual void setId(Object id)
        {
        this.id = id;
        }
    

        public virtual Object getId()
        {
        return this.id;
        }
    }
}

