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

    public class AllBinaryVisualDebugVibration : AllBinaryVibrationME, UpdateMyFontInterface
    {
        public DisplayInfoSingleton displayInfoSingleton;
        public TimeDelayHelper timeDelayHelper;
        public String VIBRATING;
        public MyFontProcessor myFontProcessor;
        public int32 anchor;
        public int32 width;

        public this()
        {
            this.jfields_AllBinaryVisualDebugVibration();
        }

        public void jfields_AllBinaryVisualDebugVibration()
        {
            this.displayInfoSingleton = DisplayInfoSingleton.getInstance();
            this.timeDelayHelper = new TimeDelayHelper(JInteger.MAX_VALUE);
            this.VIBRATING = "Vibrating";
            this.myFontProcessor = new UpdateMyFontProcessor(this);
            this.anchor = Anchor.TOP_LEFT;
        }
    

        public virtual void updateMeasurement(Graphics graphics)
        {
        Font font = graphics.getFont();
        this.width = font.stringWidth(this.VIBRATING);
        this.myFontProcessor = MyFontProcessor.getInstance();
        }
    

        public override void vibrate(int32 duration, int32 type, int32 volume)
        {
        this.timeDelayHelper.delay = duration;
        }
    

        public virtual void paint(Graphics graphics)
        {
        if (this.timeDelayHelper.isTimeTNT())
        {
            this.timeDelayHelper.delay = JInteger.MAX_VALUE;
            this.myFontProcessor.process(graphics);
            graphics.drawString(this.VIBRATING, this.displayInfoSingleton.getLastHalfWidth() - (this.width >> 1), 0, this.anchor);
        }
        }
    }
}

