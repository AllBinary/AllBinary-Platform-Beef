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

    public class NumberStringHud : BasicHud, PaintableInterface
    {
        public PrimitiveLongUtil primitiveLongUtil;
        public String prependString;
        public char16[] PREPEND_STRING;
        public int32 value;
        public int32 max;
        public int32 offset;
        public char16[] valueString;
        public int32 valueTotalDigits;
    

        public this(String prependString, int32 max, int32 location, int32 direction, int32 bufferZone, BasicColor basicColor) : base(location, direction, bufferZone, basicColor)
        {
        
        this.prependString = prependString;
        this.PREPEND_STRING = JString.toCharArray(prependString);
        this.valueString = PrimitiveLongSingleton.getInstance().NUMBER_CHAR_ARRAYS[0];
        this.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(max + 1);
        this.max = max;
        this.value = 0;
        if (direction == 0)
        {
            { JR.Throw(new JRuntimeException(BasicHudFactory.getInstance().DIRECTION_EXCEPTION)); return; }
        }
        }
    

        public override void updateMeasurement(Graphics graphics)
        {
        Font font = graphics.getFont();
        this.offset = font.stringWidth(this.prependString) + MyFontProcessor.defaultCharWidth(font);
        base.updateMeasurement(graphics);
        }
    

        public virtual int32 get()
        {
        return this.value;
        }
    

        public virtual void add(int32 value)
        {
        this.set(this.value + value);
        }
    

        public virtual void set(int32 value)
        {
        this.value = value;
        if (this.value > this.max)
        {
            this.value = 0;
        }
        this.valueString = this.primitiveLongUtil.getCharArray(this.value);
        this.valueTotalDigits = this.primitiveLongUtil.getCurrentTotalDigits();
        }
    

        public virtual void reduce(int32 value)
        {
        this.set(this.value - value);
        }
    

        public virtual void paint(Graphics graphics)
        {
        base.paintDX(graphics, this.PREPEND_STRING, 0, ((int32)this.PREPEND_STRING.Count), this.valueString, 0, this.valueTotalDigits, this.offset);
        }
    

        public virtual void paintXY(Graphics graphics, int32 x, int32 y)
        {
        this.myFontProcessor.process(graphics);
        char16[] charArray = this.PREPEND_STRING;
        int32 len = ((int32)this.PREPEND_STRING.Count);
        char16[] charArray2 = this.valueString;
        int32 len2 = this.valueTotalDigits;
        this.basicSetColorUtil.setBasicColorP(graphics, this.getBasicColorP());
        graphics.drawChars(charArray, 0, len, x, y, 0);
        graphics.drawChars(charArray2, 0, len2, x - this.offset, y, 0);
        }
    

        public virtual void paintThreed(Graphics graphics)
        {
        }
    }
}

