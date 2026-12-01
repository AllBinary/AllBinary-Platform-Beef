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

    public class TileLayerItem : ABCustomItem, ABCustomItemInterface
    {
        public AllBinaryTiledLayer tiledLayer;
    

        public this(String label, AllBinaryTiledLayer tiledLayer, int32 layout, String altText, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor) : base(label, backgroundBasicColor, foregroundBasicColor)
        {
        
        this.tiledLayer = tiledLayer;
        }
    

        public override void setOwner(Screen owner)
        {
        }
    

        public override int32 getMinimumWidth()
        {
        return this.tiledLayer.getWidth();
        }
    

        public override int32 getMinimumHeight()
        {
        return this.tiledLayer.getHeight();
        }
    

        public override int32 getMinContentHeight()
        {
        return this.tiledLayer.getHeight();
        }
    

        public override int32 getMinContentWidth()
        {
        return this.tiledLayer.getWidth();
        }
    

        public override int32 getPrefContentHeight(int32 width)
        {
        return this.tiledLayer.getHeight();
        }
    

        public override int32 getPrefContentWidth(int32 height)
        {
        return this.tiledLayer.getWidth();
        }
    

        public override void paintXY(Graphics graphics, int32 x, int32 y)
        {
        this.tiledLayer.setPosition(x, y, this.tiledLayer.getZP());
        this.tiledLayer.paint(graphics);
        }
    

        public override void paintUnselected(Graphics graphics, int32 x, int32 y)
        {
        }
    

        public override String getLabel()
        {
        return base.getLabel();
        }
    }
}

