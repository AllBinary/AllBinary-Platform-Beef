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

    public class BufferedGameCanvasPaintHelper : ProcessPaintable
    {
        public Canvas gameCanvas;
        public Image[] offScreenImage;
        public Image previousImage;
        public CircularIndexUtil circularIndexUtil;
        public CircularIndexUtil drawCircularIndexUtil;
        public int32 anchor;
        public const int32 MAX_IMAGES = 4;

        public void jfields_BufferedGameCanvasPaintHelper()
        {
            this.gameCanvas = NullCanvas.NULL_CANVAS;
            this.offScreenImage = new Image[BufferedGameCanvasPaintHelper.MAX_IMAGES];
            this.previousImage = NullImage.NULL_IMAGE;
            this.circularIndexUtil = CircularIndexUtil.createInstance(BufferedGameCanvasPaintHelper.MAX_IMAGES);
            this.drawCircularIndexUtil = CircularIndexUtil.createInstanceAt(BufferedGameCanvasPaintHelper.MAX_IMAGES - 1, BufferedGameCanvasPaintHelper.MAX_IMAGES);
            this.anchor = Anchor.TOP_LEFT;
        }
    

        public this(AllBinaryGameCanvas gameCanvas)
        {
            this.jfields_BufferedGameCanvasPaintHelper();
        { JR.Throw(new JException("No Longer Used")); return; }
        }
    

        public override void process()
        {
        MyCanvas myCanvas = (((MyCanvas)(Object)(this.gameCanvas)));
        myCanvas.draw(this.offScreenImage[this.circularIndexUtil.getIndex()].getGraphics());
        this.circularIndexUtil.next();
        this.drawCircularIndexUtil.next();
        }
    

        public override void paint(Graphics graphics)
        {
        this.previousImage = this.offScreenImage[this.drawCircularIndexUtil.getIndex()];
        graphics.drawImage(this.previousImage, 0, 0, this.anchor);
        }
    }
}

