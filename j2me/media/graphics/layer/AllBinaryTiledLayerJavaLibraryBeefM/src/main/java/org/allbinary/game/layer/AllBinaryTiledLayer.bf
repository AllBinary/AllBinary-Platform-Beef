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

    public class AllBinaryTiledLayer : Layer, NamedInterface, PaintableInterface
    {
        public int32 cellWidth;
        public int32 cellHeight;
        public int32 halfWidth;
        public int32 halfHeight;
        public int32 halfCellWidth;
        public int32 halfCellHeight;
        public Object dataId;
    

        public this(Object dataId, int32 width, int32 height, int32 cellWidth, int32 cellHeight) : base(0, 0)
        {
        
        this.dataId = dataId;
        this.setLayerWidth(width);
        this.setLayerHeight(height);
        base.setPosition(0, 0, 0);
        this.cellWidth = cellWidth;
        this.cellHeight = cellHeight;
        this.halfWidth = (this.getWidth() >> 1);
        this.halfHeight = (this.getHeight() >> 1);
        this.halfCellWidth = (cellWidth >> 1);
        this.halfCellHeight = (cellHeight >> 1);
        }
    

        public virtual void setCells(int32[][] mapTwoDArray)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("Start: r: ");
        stringBuffer.appendint(((int32)mapTwoDArray.Count));
        stringBuffer.append_(" c: ");
        stringBuffer.appendint(((int32)mapTwoDArray[0].Count));
        stringBuffer.append_(" rows: ");
        stringBuffer.appendint(this.getRows());
        stringBuffer.append_(" columns: ");
        stringBuffer.appendint(this.getColumns());
        this.logUtil.putF(JR.toString(stringBuffer), this, "setCells");
        int32 rows = this.getRows();
        int32 columns = this.getColumns();
        for (int32 col = 0; col < columns; col++)
        {
            for (int32 row = 0; row < rows; row++)
            {
                this.setCell(col, row, mapTwoDArray[row][col]);
            }
        }
        }
    

        public virtual void updateCells(int32[][] mapTwoDArray, int32 fromTileId, int32 toTileId)
        {
        int32 rows = this.getRows();
        int32 columns = this.getColumns();
        for (int32 col = 0; col < columns; col++)
        {
            for (int32 row = 0; row < rows; row++)
            {
                if (fromTileId == mapTwoDArray[row][col])
                {
                    mapTwoDArray[row][col] = toTileId;
                    this.setCell(col, row, mapTwoDArray[row][col]);
                }
            }
        }
        }
    

        public virtual String getName()
        {
        return JR.getClass(this);
        }
    

        public override void paint(Graphics graphics)
        {
        }
    

        public virtual void paintThreed(Graphics graphics)
        {
        }
    

        public virtual int32 getX2()
        {
        return this.x + this.getWidth();
        }
    

        public virtual int32 getY2()
        {
        return this.y + this.getHeight();
        }
    

        public virtual int32 getZ2()
        {
        return ((int32)((this.z + this.getDepth())));
        }
    

        public virtual int32 getCellWidth()
        {
        return this.cellWidth;
        }
    

        public virtual int32 getCellHeight()
        {
        return this.cellHeight;
        }
    

        public virtual int32 getCell(int32 col, int32 row)
        {
        return -1;
        }
    

        public virtual int32 getColumns()
        {
        return -1;
        }
    

        public virtual int32 getRows()
        {
        return -1;
        }
    

        public virtual void setCell(int32 col, int32 row, int32 tileIndex)
        {
        }
    

        public virtual int32 getHalfWidth()
        {
        return this.halfWidth;
        }
    

        public virtual int32 getHalfHeight()
        {
        return this.halfHeight;
        }
    

        public virtual Object getDataId()
        {
        return this.dataId;
        }
    

        public virtual int32 getHalfCellWidth()
        {
        return this.halfCellWidth;
        }
    

        public virtual int32 getHalfCellHeight()
        {
        return this.halfCellHeight;
        }
    

        public virtual bool isOnTileLayer(int32 column, int32 row)
        {
        if ((((this.getColumns() > column) && (this.getRows() > row)) && (row >= 0)) && (column >= 0))
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual int32 getAnimatedTile(int32 animationTileIndex)
        {
        return animationTileIndex;
        }
    }
}

