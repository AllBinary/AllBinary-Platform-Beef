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

    public class HelpPaintable : Paintable, UpdateMyFontInterface
    {
        public DisplayInfoSingleton displayInfo;
        public MyFontProcessor updateMyFontProcessor;
        public MyFontProcessor myFontProcessor;
        public int32 anchor;
        public String title;
        public String[] inputInfo;
        public BasicColor basicColor;
        public int32 titleBeginWidth;
        public int32[] beginWidthArray;
        public int32 charHeight;

        public void jfields_HelpPaintable()
        {
            this.displayInfo = DisplayInfoSingleton.getInstance();
            this.updateMyFontProcessor = new UpdateMyFontProcessor(this);
            this.myFontProcessor = this.updateMyFontProcessor;
            this.anchor = Anchor.TOP_LEFT;
            this.inputInfo = StringUtil.getInstance().getArrayInstance();
            this.beginWidthArray = NullUtil.getInstance().NULL_INT_ARRAY;
        }
    

        public this(String title, BasicColor backgroundBasicColor, BasicColor basicColor)
        {
            this.jfields_HelpPaintable();
        this.title = title;
        this.basicColor = basicColor;
        }
    

        public virtual void updateMeasurement(Graphics graphics)
        {
        Font font = graphics.getFont();
        this.titleBeginWidth = (font.stringWidth(this.title) >> 1);
        this.charHeight = font.getHeight();
        int32 size = ((int32)this.inputInfo.Count);
        for (int32 index = 0; index < size; index++)
        {
            this.beginWidthArray[index] = (font.stringWidth(this.inputInfo[index]) >> 1);
        }
        this.myFontProcessor = MyFontProcessor.getInstance();
        }
    

        public virtual void setInputInfoP(String[] inputInfo)
        {
        this.inputInfo = inputInfo;
        this.beginWidthArray = new int32[((int32)this.inputInfo.Count)];
        this.myFontProcessor = this.updateMyFontProcessor;
        }
    

        public override void paint(Graphics graphics)
        {
        this.myFontProcessor.process(graphics);
        int32 halfWidth = this.displayInfo.getLastHalfWidth();
        graphics.setColor(this.basicColor.intValue());
        graphics.drawString(this.title, halfWidth - this.titleBeginWidth, this.charHeight, this.anchor);
        int32 size = ((int32)this.inputInfo.Count);
        for (int32 index = 0; index < size; index++)
        {
            graphics.drawString(this.inputInfo[index], halfWidth - this.beginWidthArray[index], (index + 3) * this.charHeight, this.anchor);
        }
        }
    }
}

