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

    public class CanvasDrawLineString : UpdateMyFontInterface
    {
        public DrawStringUtil drawStringUtil;
        public MyFontProcessor myFontProcessor;
        public int32 x;
        public int32 y;
        public int32 fontHeight;
        public static CanvasDrawLineString NULL_CANVAS_DRAW_LINE_STRING;

        static this()
        {
            CanvasDrawLineString.NULL_CANVAS_DRAW_LINE_STRING = new CanvasDrawLineString(0, 0);
        }

        public void jfields_CanvasDrawLineString()
        {
            this.drawStringUtil = DrawStringUtil.getInstance();
            this.myFontProcessor = new UpdateMyFontProcessor(this);
            this.fontHeight = 0;
        }
    

        public this(int32 x, int32 y)
        {
            this.jfields_CanvasDrawLineString();
        this.x = x;
        this.y = y;
        }
    

        public virtual void updateMeasurement(Graphics graphics)
        {
        Font font = graphics.getFont();
        this.fontHeight = font.getHeight();
        this.myFontProcessor = MyFontProcessor.getInstance();
        }
    

        public virtual void paint(Graphics graphics, String string_, int32 line)
        {
        this.myFontProcessor.process(graphics);
        this.drawStringUtil.drawCenterString(graphics, string_, 0, JString.length(string_), this.x, this.y + (line * this.fontHeight));
        }
    }
}

