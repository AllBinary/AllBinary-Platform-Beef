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

    public class FullScreenPaintable : Paintable, UpdateMyFontInterface
    {
        public DisplayInfoSingleton displayInfo;
        public MyFontProcessor myFontProcessor;
        public String FULLSCREEN_TEXT;
        public int32 anchor;
        public int32 Y;
        public int32 beginWidth;

        public void jfields_FullScreenPaintable()
        {
            this.displayInfo = DisplayInfoSingleton.getInstance();
            this.myFontProcessor = new UpdateMyFontProcessor(this);
            this.FULLSCREEN_TEXT = "F11 - Toggle Fullscreen";
            this.anchor = Anchor.TOP_LEFT;
        }
    

        public static FullScreenPaintable getInstance()
        {
        return new FullScreenPaintable();
        }
    

        public this()
        {
            this.jfields_FullScreenPaintable();
        }
    

        public virtual void updateMeasurement(Graphics graphics)
        {
        Font font = graphics.getFont();
        this.Y = 4 * font.getHeight();
        this.beginWidth = (font.stringWidth(this.FULLSCREEN_TEXT) >> 1);
        this.myFontProcessor = MyFontProcessor.getInstance();
        }
    

        public override void paint(Graphics graphics)
        {
        this.myFontProcessor.process(graphics);
        int32 halfWidth = this.displayInfo.getLastHalfWidth();
        int32 height = this.displayInfo.getLastHeight();
        graphics.drawString(this.FULLSCREEN_TEXT, halfWidth - this.beginWidth, height - this.Y, this.anchor);
        }
    }
}

