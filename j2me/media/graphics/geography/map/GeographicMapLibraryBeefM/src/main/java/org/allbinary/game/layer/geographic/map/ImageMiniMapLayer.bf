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

    public class ImageMiniMapLayer : MiniMapLayer
    {
        public Image image;
        public int32 anchor;

        public void jfields_ImageMiniMapLayer()
        {
            this.image = NullImage.NULL_IMAGE;
            this.anchor = Anchor.TOP_LEFT;
        }
    

        public this(BasicGeographicMap geographicMapInterface, ViewPositionBase viewPosition) : base(geographicMapInterface, viewPosition)
        {
            this.jfields_ImageMiniMapLayer();
        
        }
    

        public override void init()
        {
        int32 aWidth = this.allBinaryTiledLayer.getWidth();
        int32 aHeight = this.allBinaryTiledLayer.getHeight();
        this.image = PaintableToImageUtil.getImage(this.allBinaryTiledLayer, aWidth, aHeight);
        }
    

        public override void paint(Graphics graphics)
        {
        graphics.drawImage(this.image, this.x, this.y, this.anchor);
        this.paintDots(graphics);
        }
    }
}

