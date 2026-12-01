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

    public class SimpleTextPaintable : Paintable, UpdateMyFontInterface
    {
        public DisplayInfoSingleton displayInfoSingleton;
        public MyFontProcessor updateMyFontProcessor;
        public MyFontProcessor myFontProcessor;
        public String text;
        public BasicColor basicColor;
        public int32 topScoresWidth;
        public int32 fontHeight;
        public int32 anchor;

        public void jfields_SimpleTextPaintable()
        {
            this.displayInfoSingleton = DisplayInfoSingleton.getInstance();
            this.updateMyFontProcessor = new UpdateMyFontProcessor(this);
            this.myFontProcessor = this.updateMyFontProcessor;
            this.topScoresWidth = 0;
            this.fontHeight = 0;
            this.anchor = Anchor.TOP_LEFT;
        }
    

        public this(String text, BasicColor basicColor)
        {
            this.jfields_SimpleTextPaintable();
        this.text = text;
        this.basicColor = basicColor;
        }
    

        public virtual void updateMeasurement(Graphics graphics)
        {
        Font font = graphics.getFont();
        this.topScoresWidth = (font.stringWidth(this.text) >> 1);
        this.fontHeight = font.getHeight();
        this.myFontProcessor = MyFontProcessor.getInstance();
        }
    

        public override void paint(Graphics graphics)
        {
        this.myFontProcessor.process(graphics);
        int32 width = this.displayInfoSingleton.getLast()[this.displayInfoSingleton.WIDTH];
        graphics.setColor(this.getBasicColorP().intValue());
        graphics.drawString(this.text, (width >> 1) - this.topScoresWidth, this.fontHeight, this.anchor);
        }
    

        public override void setBasicColorP(BasicColor basicColor)
        {
        this.basicColor = basicColor;
        }
    

        public BasicColor getBasicColorP()
        {
        return this.basicColor;
        }
    

        public virtual void setText(String text)
        {
        this.text = text;
        this.myFontProcessor = this.updateMyFontProcessor;
        }
    

        public virtual String getText()
        {
        return this.text;
        }
    }
}

