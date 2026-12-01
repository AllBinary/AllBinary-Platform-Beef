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

    public class GamePerformanceInitUpdatePaintable : InitUpdatePaintable, UpdateMyFontInterface
    {
        public int32 halfHeight;
        public int32[] yArray;
        public MyFontProcessor myFontProcessor;
        public char16[][] baseRefreshHelperCharArray;
        public int32 defaultStringWidth;
        public int32 RED;

        public this()
        {
            this.jfields_GamePerformanceInitUpdatePaintable();
        }

        public void jfields_GamePerformanceInitUpdatePaintable()
        {
            this.halfHeight = DisplayInfoSingleton.getInstance().getLastHalfHeight();
            this.yArray = new int32[] (this.halfHeight + 30, this.halfHeight + 30, (this.halfHeight + 30) + 15, (this.halfHeight + 30) + 15, (this.halfHeight + 30) + 30, (this.halfHeight + 30) + 30, (this.halfHeight + 30) + 45, (this.halfHeight + 30) + 45);
            this.myFontProcessor = new UpdateMyFontProcessor(this);
            this.baseRefreshHelperCharArray = JR.newArray2<char16>(0, 0);
            this.RED = BasicColorFactory.getInstance().RED.intValue();
        }
    

        public virtual void updateMeasurement(Graphics graphics)
        {
        Font font = graphics.getFont();
        this.defaultStringWidth = MyFontProcessor.defaultStringWidth(font, 2);
        this.myFontProcessor = MyFontProcessor.getInstance();
        }
    

        public override void init()
        {
        }
    

        public override void update()
        {
        this.baseRefreshHelperCharArray = GameStatisticsFactory.getInstance().to2DCharArray();
        }
    

        public override void paint(Graphics graphics)
        {
        this.myFontProcessor.process(graphics);
        graphics.setColor(this.RED);
        char16[] charArray = null;
        char16[] charArray2 = null;
        int32 size2 = 0;
        int32 size3 = 0;
        int32 size = ((int32)this.baseRefreshHelperCharArray.Count) - 2;
        for (int32 index = size; index >= 0; index -= 2)
        {
            charArray = this.baseRefreshHelperCharArray[index];
            charArray2 = this.baseRefreshHelperCharArray[index + 1];
            size2 = ((int32)charArray.Count);
            size3 = ((int32)charArray2.Count);
            graphics.drawChars(charArray, 0, size2, 0, this.yArray[index], 0);
            graphics.drawChars(charArray2, 0, size3, size2 * this.defaultStringWidth, this.yArray[index + 1], 0);
        }
        }
    }
}

