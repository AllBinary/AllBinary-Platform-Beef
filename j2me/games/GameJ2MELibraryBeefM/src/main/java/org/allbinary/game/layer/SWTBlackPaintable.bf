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

    public class SWTBlackPaintable : Paintable
    {
        public BasicColorSetUtil basicSetColorUtil;
        public BasicColor BLACK;

        public this()
        {
            this.jfields_SWTBlackPaintable();
        }

        public void jfields_SWTBlackPaintable()
        {
            this.basicSetColorUtil = BasicColorSetUtil.getInstance();
            this.BLACK = BasicColorFactory.getInstance().BLACK;
        }
    

        public override void paint(Graphics graphics)
        {
        this.basicSetColorUtil.setBasicColorP(graphics, this.BLACK);
        }
    }
}

