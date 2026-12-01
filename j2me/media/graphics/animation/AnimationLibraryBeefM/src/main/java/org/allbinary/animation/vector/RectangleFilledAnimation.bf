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

    public class RectangleFilledAnimation : Animation, ColorCompositeInterface
    {
        public int32 widthP;
        public int32 heightP;
    

        public this(int32 width, int32 height, BasicColor basicColor)
        {
        this.widthP = width;
        this.heightP = height;
        this.setBasicColorP(basicColor);
        }
    

        public override void nextFrame()
        {
        }
    

        public override void paintXY(Graphics graphics, int32 x, int32 y)
        {
        this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor());
        graphics.fillRect(x, y, this.widthP, this.heightP);
        }
    

        public virtual void setWidth(int32 width)
        {
        this.widthP = width;
        }
    

        public virtual void setHeight(int32 height)
        {
        this.heightP = height;
        }
    

        public override BasicColor getBasicColorP()
        {
        return base.getBasicColorP();
        }
    

        public override void setBasicColorP(BasicColor basicColor)
        {
        base.setBasicColorP(basicColor);
        }
    }
}

