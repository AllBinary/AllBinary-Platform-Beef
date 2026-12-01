// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2003 AllBinary 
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

    public class RTSLayerTextAnimation : Animation, UpdateMyFontInterface
    {
        public Image image;
        public String text;
        public MyFontProcessor myFontProcessor;
        public int32 fontHeight;

        public void jfields_RTSLayerTextAnimation()
        {
            this.myFontProcessor = new UpdateMyFontProcessor(this);
            this.fontHeight = 0;
        }
    

        public this(String text, Image image)
        {
            this.jfields_RTSLayerTextAnimation();
        this.text = text;
        this.image = image;
        }
    

        public virtual void updateMeasurement(Graphics graphics)
        {
        Font font = graphics.getFont();
        this.fontHeight = font.getHeight();
        this.myFontProcessor = MyFontProcessor.getInstance();
        }
    

        public override void paintXY(Graphics graphics, int32 x, int32 y)
        {
        this.myFontProcessor.process(graphics);
        base.paintXY(graphics, x, y);
        int32 adjustedCostY = this.image.getHeight() - this.fontHeight;
        graphics.drawString(this.text, x, y + adjustedCostY, 0);
        }
    }
}

