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

    public class TouchButtonsPaintable : Paintable
    {
        public BasicColor foregroundBasicColor;
        public int32 foregroundColor;
        public BasicColorSetUtil basicSetColorUtil;
        public TouchButtonFactory touchButtonFactory;

        public void jfields_TouchButtonsPaintable()
        {
            this.basicSetColorUtil = BasicColorSetUtil.getInstance();
            this.touchButtonFactory = TouchButtonFactory.getInstance();
        }
    

        public this(BasicColor basicColor)
        {
            this.jfields_TouchButtonsPaintable();
        this.foregroundBasicColor = basicColor;
        this.foregroundColor = basicColor.intValue();
        }
    

        public override void paint(Graphics graphics)
        {
        BasicArrayList list = this.touchButtonFactory.getList();
        this.basicSetColorUtil.setBasicColorP3(graphics, this.foregroundBasicColor, this.foregroundColor);
        TouchButton touchButton = null;
        for (int32 index = list.size(); (--index) >= 0; )
        {
            touchButton = ((TouchButton)(Object)(list.objectArray[index]));
            touchButton.paint(graphics);
        }
        for (int32 index = list.size(); (--index) >= 0; )
        {
            touchButton = ((TouchButton)(Object)(list.objectArray[index]));
            touchButton.paintHint(graphics);
        }
        }
    }
}

