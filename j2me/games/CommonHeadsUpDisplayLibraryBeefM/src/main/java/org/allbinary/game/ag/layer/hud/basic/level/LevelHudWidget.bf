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

    public class LevelHudWidget : BasicHud, PaintableInterface
    {
        public int32 level;
        public int32 maxlevel;
        public char16[] levelString;
        public char16[] levelNumberCharArray;
        public int32 levelNumberTotalDigits;
        public int32 offset;
        public PrimitiveLongUtil primitiveLongUtil;

        public void jfields_LevelHudWidget()
        {
            this.levelNumberCharArray = NullUtil.getInstance().NULL_CHAR_ARRAY;
        }
    

        public static LevelHudWidget createHud(int32 maxlevel, int32 location, int32 direction)
        {
        return new LevelHudWidget(maxlevel, location, direction);
        }
    

        public this(int32 maxlevel, int32 location, int32 direction) : base(location, direction, 2, BasicColorFactory.getInstance().GREY)
        {
            this.jfields_LevelHudWidget();
        
        this.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(1000);
        String LEVEL = "Lv ";
        this.levelString = JString.toCharArray(LEVEL);
        this.maxlevel = maxlevel;
        this.level = maxlevel;
        this.update();
        this.updateMaxHeight = 14;
        }
    

        public override void updateMeasurement(Graphics graphics)
        {
        Font font = graphics.getFont();
        this.updateMaxWidth = font.getSize() * 4;
        this.offset = font.charsWidth(this.levelString, 0, ((int32)this.levelString.Count)) + font.getSize();
        base.updateMeasurement(graphics);
        }
    

        public void update()
        {
        this.levelNumberCharArray = this.primitiveLongUtil.getCharArray(this.level);
        this.levelNumberTotalDigits = this.primitiveLongUtil.getCurrentTotalDigits();
        }
    

        public virtual void setLevel(int32 level)
        {
        this.level = level;
        this.update();
        }
    

        public virtual void nextLevel()
        {
        this.level++;
        this.update();
        }
    

        public virtual void previousLevel()
        {
        this.level--;
        if (this.level < 0)
        {
            this.level = 0;
        }
        this.update();
        }
    

        public virtual bool isComplete()
        {
        if (this.level <= this.maxlevel)
        {
            return false;
        }
        else
        {
            return true;
        }
        }
    

        public virtual void paint(Graphics graphics)
        {
        base.paintDX(graphics, this.levelString, 0, ((int32)this.levelString.Count), this.levelNumberCharArray, 0, this.levelNumberTotalDigits, this.offset);
        }
    

        public virtual void paintThreed(Graphics graphics)
        {
        }
    }
}

