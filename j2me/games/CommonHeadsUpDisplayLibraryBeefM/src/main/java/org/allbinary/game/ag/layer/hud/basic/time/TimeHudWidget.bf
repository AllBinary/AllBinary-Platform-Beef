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

    public class TimeHudWidget : BasicHud
    {
        public String TIME_STRING;
        public char16[] TIME_CHAR_ARRAY;
        public int32 offset;
        public char16[] string_;
        public int32 totalDigits;
        public HudTimer timer;

        public void jfields_TimeHudWidget()
        {
            this.TIME_STRING = "Time ";
            this.TIME_CHAR_ARRAY = new char16[] (((char16)'T'), ((char16)'i'), ((char16)'m'), ((char16)'e'), ((char16)' '));
            this.string_ = PrimitiveLongSingleton.getInstance().ZERO;
            this.totalDigits = 1;
        }
    

        public static TimeHudWidget getInstance(int32 location, int32 direction, BasicColor basicColor, HudTimer timer)
        {
        return new TimeHudWidget(location, direction, 2, basicColor, timer);
        }
    

        public this(int32 location, int32 direction, int32 bufferZone, BasicColor basicColor, HudTimer timer) : base(location, direction, bufferZone, basicColor)
        {
            this.jfields_TimeHudWidget();
        
        this.timer = timer;
        this.set();
        this.updateMaxHeight = 14;
        }
    

        public override void updateMeasurement(Graphics graphics)
        {
        Font font = graphics.getFont();
        this.updateMaxWidth = font.getSize() * 5;
        this.offset = font.stringWidth(this.TIME_STRING) + MyFontProcessor.defaultStringWidth(font, 3);
        base.updateMeasurement(graphics);
        }
    

        public virtual void update()
        {
        this.timer.update();
        this.set();
        }
    

        public void set()
        {
        this.string_ = this.timer.getTimeChars();
        this.totalDigits = this.timer.getCurrentTotalDigits();
        }
    

        public virtual HudTimer getTimer()
        {
        return this.timer;
        }
    

        public virtual void paint(Graphics graphics)
        {
        base.paintDX(graphics, this.TIME_CHAR_ARRAY, 0, ((int32)this.TIME_CHAR_ARRAY.Count), this.string_, 0, this.totalDigits, this.offset);
        }
    }
}

