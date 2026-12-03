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

    public class AllBinaryJ2METiledLayer : AllBinaryTiledLayer
    {
        public TiledLayer tiledLayerP;
        public int32 debugColor;
        public Font font2;

        public void jfields_AllBinaryJ2METiledLayer()
        {
            this.font2 = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 4);
        }
    

        public this(Object dataId, TiledLayer tiledLayer, int32[][] mapTwoDArray, int32 debugColor) : base(dataId, tiledLayer.getWidth(), tiledLayer.getHeight(), tiledLayer.getCellWidth(), tiledLayer.getCellHeight())
        {
            this.jfields_AllBinaryJ2METiledLayer();
        
        this.tiledLayerP = tiledLayer;
        this.debugColor = debugColor;
        this.setCells(mapTwoDArray);
        }
    

        public override void paint(Graphics graphics)
        {
        this.tiledLayerP.paint(graphics);
        }
    

        public virtual void paintDebug(Graphics graphics)
        {
        Font font = graphics.getFont();
        graphics.setFont(this.font2);
        graphics.setColor(this.debugColor);
        int32 x = this.tiledLayerP.getX();
        int32 y = this.tiledLayerP.getY();
        int32 firstColumn = 0;
        int32 firstRow = 0;
        int32 totalColumns = this.tiledLayerP.getColumns();
        int32 totalRows = this.tiledLayerP.getRows();
        int32 x0 = x;
        int32 tile = 0;
        int32 tileHeight = this.tiledLayerP.getCellHeight();
        int32 tileWidth = this.tiledLayerP.getCellWidth();
        CommonSeps commonSeps = CommonSeps.getInstance();
        StringMaker stringMaker = new StringMaker();
        for (int32 rowIndex = firstRow; rowIndex < totalRows; rowIndex++, y += tileHeight)
        {
            x = x0;
            for (int32 columnIndex = firstColumn; columnIndex < totalColumns; columnIndex++, x += tileWidth)
            {
                tile = this.tiledLayerP.getCell(columnIndex, rowIndex);
                if (tile < 0)
                {
                    tile = this.tiledLayerP.getAnimatedTile(tile);
                }
                if (tile == 0)
                {
                    continue;
                }
                tile--;
                stringMaker.delete_(0, stringMaker.length());
                graphics.drawString(JR.toString(stringMaker.appendint(columnIndex).append_(commonSeps.COMMA).appendint(rowIndex).append_(commonSeps.COLON).appendint(tile)), x + 5, y + 10, 0);
            }
        }
        graphics.setFont(font);
        }
    

        public override void moveDXY(int32 dx, int32 dy)
        {
        this.tiledLayerP.move(dx, dy);
        base.moveDXY(-((dx)), -((dy)));
        }
    

        public override void setPosition(int32 x, int32 y, int32 z)
        {
        this.tiledLayerP.setPosition(x, y);
        base.setPosition(-((x)), -((y)), z);
        }
    

        public virtual TiledLayer getTiledLayer()
        {
        return this.tiledLayerP;
        }
    

        public override int32 getCellWidth()
        {
        return this.tiledLayerP.getCellWidth();
        }
    

        public override int32 getCellHeight()
        {
        return this.tiledLayerP.getCellHeight();
        }
    

        public override int32 getCell(int32 col, int32 row)
        {
        return this.tiledLayerP.getCell(col, row);
        }
    

        public override int32 getColumns()
        {
        return this.tiledLayerP.getColumns();
        }
    

        public override int32 getRows()
        {
        return this.tiledLayerP.getRows();
        }
    

        public override void setCell(int32 col, int32 row, int32 index)
        {
        this.tiledLayerP.setCell(col, row, index);
        }
    

        public override int32 getAnimatedTile(int32 animationTileIndex)
        {
        return this.tiledLayerP.getAnimatedTile(animationTileIndex);
        }
    }
}

