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

    public class OwnershipPaintable : Paintable, UpdateMyFontInterface
    {
        public LogUtil logUtil;
        public DisplayInfoSingleton displayInfo;
        public MyFontProcessor myFontProcessor;
        public String COPYRIGHT;
        public BasicColor basicColor;
        public int32 color;
        public int32 anchor;
        public int32 COPYRIGHT_Y;
        public int32 beginWidth;

        public void jfields_OwnershipPaintable()
        {
            this.logUtil = LogUtil.getInstance();
            this.displayInfo = DisplayInfoSingleton.getInstance();
            this.myFontProcessor = new UpdateMyFontProcessor(this);
            this.COPYRIGHT = "AllBinary Copyright (c) 2011";
            this.basicColor = BasicColorFactory.getInstance().WHITE;
            this.color = this.basicColor.intValue();
            this.anchor = Anchor.TOP_LEFT;
        }
    

        public static OwnershipPaintable getInstance()
        {
        return new OwnershipPaintable();
        }
    

        public this()
        {
            this.jfields_OwnershipPaintable();
        }
    

        public virtual void updateMeasurement(Graphics graphics)
        {
        Font font = graphics.getFont();
        this.COPYRIGHT_Y = 2 * font.getHeight();
        this.beginWidth = (font.stringWidth(this.COPYRIGHT) >> 1);
        this.myFontProcessor = MyFontProcessor.getInstance();
        }
    

        public override void setBasicColorP(BasicColor basicColor)
        {
        this.basicColor = basicColor;
        this.color = basicColor.intValue();
        }
    

        public virtual BasicColor getBasicColorP()
        {
        return this.basicColor;
        }
    

        public override void paint(Graphics graphics)
        {
        this.myFontProcessor.process(graphics);
        graphics.setColor(this.color);
        int32 halfWidth = this.displayInfo.getLastHalfWidth();
        int32 height = this.displayInfo.getLastHeight();
        graphics.drawString(this.COPYRIGHT, halfWidth - this.beginWidth, height - this.COPYRIGHT_Y, this.anchor);
        }
    }
}

