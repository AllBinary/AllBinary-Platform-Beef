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

    public class ColorFillBasePaintable : Paintable, ColorCompositeInterface
    {
        public BasicColor basicColor;
        public int32 colorP;

        public void jfields_ColorFillBasePaintable()
        {
            this.basicColor = BasicColorFactory.getInstance().WHITE;
        }
    

        public this(BasicColor basicColor)
        {
            this.jfields_ColorFillBasePaintable();
        this.setBasicColorP(basicColor);
        }
    

        public override void setBasicColorP(BasicColor basicColor)
        {
        this.basicColor = basicColor;
        this.setColor(this.getBasicColorP().intValue());
        }
    

        public virtual BasicColor getBasicColorP()
        {
        return this.basicColor;
        }
    

        public virtual int32 getColor()
        {
        return this.colorP;
        }
    

        public virtual void setColor(int32 color)
        {
        this.colorP = color;
        }
    

        public override void paint(Graphics graphics)
        {
        }
    }
}

