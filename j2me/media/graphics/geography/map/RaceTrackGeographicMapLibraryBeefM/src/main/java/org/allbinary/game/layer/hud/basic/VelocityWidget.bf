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

    public class VelocityWidget : BasicHud
    {
        public char16[] KILOMETERS_PER_HOUR_STR;
        public int32 totalChars;
        public int32 velocity;
        public int32 maxVelocity;
        public char16[] string_;
        public int32 totalDigits;
        public int32 powerOfTenVelocity;
        public PrimitiveLongUtil primitiveLongUtil;
        public int32 offset;
        public int32 offset2;

        public void jfields_VelocityWidget()
        {
            this.KILOMETERS_PER_HOUR_STR = new char16[] (((char16)' '), ((char16)'k'), ((char16)'m'), ((char16)'/'), ((char16)'h'));
            this.totalChars = ((int32)this.KILOMETERS_PER_HOUR_STR.Count);
            this.string_ = PrimitiveLongSingleton.getInstance().ZERO;
            this.totalDigits = 1;
            this.offset = 0;
            this.offset2 = 0;
        }
    

        public this(int32 powerOfTenVelocity, int32 location, int32 direction, BasicColor basicColor) : base(location, direction, 2, basicColor)
        {
            this.jfields_VelocityWidget();
        
        this.powerOfTenVelocity = powerOfTenVelocity;
        this.maxVelocity = powerOfTenVelocity;
        this.velocity = 0;
        this.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(powerOfTenVelocity);
        this.updateMaxHeight = 14;
        }
    

        public override void updateMeasurement(Graphics graphics)
        {
        Font font = graphics.getFont();
        this.updateMaxWidth = font.getSize() * ((5 + MathUtil.getInstance().getTotalDigits(this.powerOfTenVelocity)) + 1);
        base.updateMeasurement(graphics);
        this.offset = MyFontProcessor.defaultStringWidth(font, this.primitiveLongUtil.getMaxDigits()) + MyFontProcessor.defaultStringWidth(font, 2);
        this.offset2 = (this.offset - MyFontProcessor.defaultStringWidth(font, this.totalDigits)) - MyFontProcessor.defaultStringWidth(font, 2);
        }
    

        public virtual int32 get()
        {
        return this.velocity;
        }
    

        public virtual void add(int32 value)
        {
        this.set(this.velocity + value);
        }
    

        public virtual void set(int32 value)
        {
        int32 lastVelocity = this.velocity;
        this.velocity = value;
        if (this.velocity > this.maxVelocity)
        {
            this.velocity = 0;
        }
        if (lastVelocity != this.velocity)
        {
            this.string_ = this.primitiveLongUtil.getCharArray(this.velocity * 18);
            if (OpenGLFeatureUtil.getInstance().isAnyThreed())
            {
                this.totalDigits = this.primitiveLongUtil.getCurrentTotalDigits() + 1;
            }
            else
            {
                this.totalDigits = this.primitiveLongUtil.getCurrentTotalDigits();
            }
            this.myFontProcessor = this.updateMyFontProcessor;
        }
        }
    

        public virtual void reduce(int32 value)
        {
        this.set(this.velocity - value);
        }
    

        public virtual void paint(Graphics graphics)
        {
        base.paintDXY(graphics, this.string_, 0, this.totalDigits, this.KILOMETERS_PER_HOUR_STR, 0, this.totalChars, this.offset2, this.offset);
        }
    }
}

