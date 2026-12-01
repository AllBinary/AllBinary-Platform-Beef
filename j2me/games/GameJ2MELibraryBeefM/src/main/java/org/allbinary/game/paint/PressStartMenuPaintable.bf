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

    public class PressStartMenuPaintable : Paintable, UpdateMyFontInterface
    {
        public DisplayInfoSingleton displayInfo;
        public String PRESS_START;
        public String KEY_START;
        public String MENU_START;
        public MyFontProcessor myFontProcessor;
        public String startString;
        public TimeDelayHelper timeDelayHelper;
        public bool flash;
        public int32 anchor;
        public int32 beginWidth;
        public int32 line;

        public void jfields_PressStartMenuPaintable()
        {
            this.displayInfo = DisplayInfoSingleton.getInstance();
            this.PRESS_START = "Press Screen To Start";
            this.KEY_START = "Press or Click F2 To Begin";
            this.MENU_START = "Press Start From The Menu To Begin";
            this.myFontProcessor = new UpdateMyFontProcessor(this);
            this.startString = StringUtil.getInstance().EMPTY_STRING;
            this.timeDelayHelper = new TimeDelayHelper(1100);
            this.anchor = Anchor.TOP_LEFT;
        }
    

        public this()
        {
            this.jfields_PressStartMenuPaintable();
        if (TouchScreenFactory.getInstance().isTouch())
        {
            this.startString = this.PRESS_START;
        }
        else if (AppletUtil.isAppletLoader(this))
        {
            this.startString = this.KEY_START;
        }
        else
        {
            this.startString = this.MENU_START;
        }
        }
    

        public virtual void updateMeasurement(Graphics graphics)
        {
        Font font = graphics.getFont();
        this.beginWidth = (graphics.getFont().stringWidth(this.startString) >> 1);
        this.line = (4 * MyFontProcessor.defaultCharWidth(font)) + (font.getHeight() >> 1);
        this.myFontProcessor = MyFontProcessor.getInstance();
        }
    

        public override void paint(Graphics graphics)
        {
        if (this.timeDelayHelper.isTimeTNT())
        {
            if (this.isFlash())
            {
                this.setFlash(false);
            }
            else
            {
                this.setFlash(true);
            }
        }
        if (this.isFlash())
        {
            this.myFontProcessor.process(graphics);
            graphics.drawString(this.startString, this.displayInfo.getLastHalfWidth() - this.beginWidth, this.displayInfo.getLastHeight() - this.line, this.anchor);
        }
        }
    

        public void setFlash(bool flash)
        {
        this.flash = flash;
        }
    

        public bool isFlash()
        {
        return this.flash;
        }
    }
}

