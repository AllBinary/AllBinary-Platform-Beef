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

    public class AboutPaintable : Paintable, UpdateMyFontInterface
    {
        public DisplayInfoSingleton displayInfoSingleton;
        public String ABOUT;
        public String[] info;
        public String[] developers;
        public Paintable[] paintableArray;
        public MyFontProcessor myFontProcessor;
        public int32 charHeight;
        public int32 aboutBeginWidth;
        public int32[] infoBeginWidth;
        public int32[] developersBeginWidth;
        public int32 anchor;

        public void jfields_AboutPaintable()
        {
            this.displayInfoSingleton = DisplayInfoSingleton.getInstance();
            this.ABOUT = CanvasStrings.getInstance().ABOUT;
            this.paintableArray = new Paintable[] (this);
            this.myFontProcessor = new UpdateMyFontProcessor(this);
            this.anchor = Anchor.TOP_LEFT;
        }
    

        public static AboutPaintable getInstance(String[] info, String[] developers)
        {
        return new AboutPaintable(info, developers);
        }
    

        public this(String[] info, String[] developers)
        {
            this.jfields_AboutPaintable();
        this.info = info;
        this.infoBeginWidth = new int32[((int32)this.info.Count)];
        this.developers = developers;
        this.developersBeginWidth = new int32[((int32)this.developers.Count)];
        }
    

        public virtual void updateMeasurement(Graphics graphics)
        {
        Font font = graphics.getFont();
        this.charHeight = font.getHeight();
        this.aboutBeginWidth = (font.stringWidth(this.ABOUT) >> 1);
        int32 infoSize = ((int32)this.info.Count);
        for (int32 index = 0; index < infoSize; index++)
        {
            this.infoBeginWidth[index] = (font.stringWidth(this.info[index]) >> 1);
        }
        int32 size = ((int32)this.developers.Count);
        for (int32 index = 0; index < size; index++)
        {
            this.developersBeginWidth[index] = (font.stringWidth(this.developers[index]) >> 1);
        }
        this.myFontProcessor = MyFontProcessor.getInstance();
        }
    

        public virtual Paintable[] getPaintableArrayInstance()
        {
        return this.paintableArray;
        }
    

        public override void paint(Graphics graphics)
        {
        this.myFontProcessor.process(graphics);
        int32 halfWidth = this.displayInfoSingleton.getLastHalfWidth();
        graphics.drawString(this.ABOUT, halfWidth - this.aboutBeginWidth, 2 * this.charHeight, this.anchor);
        int32 infoSize = ((int32)this.info.Count);
        for (int32 index = 0; index < infoSize; index++)
        {
            graphics.drawString(this.info[index], halfWidth - this.infoBeginWidth[index], (4 + index) * this.charHeight, this.anchor);
        }
        int32 size = ((int32)this.developers.Count);
        for (int32 index = 0; index < size; index++)
        {
            graphics.drawString(this.developers[index], halfWidth - this.developersBeginWidth[index], ((5 + infoSize) + index) * this.charHeight, this.anchor);
        }
        }
    }
}

