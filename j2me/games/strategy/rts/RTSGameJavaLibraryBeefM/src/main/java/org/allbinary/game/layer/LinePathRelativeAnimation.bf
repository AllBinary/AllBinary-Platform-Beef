// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class LinePathRelativeAnimation : LinePathAnimation
    {
        public static LinePathRelativeAnimation instanceC;

        static this()
        {
            LinePathRelativeAnimation.instanceC = new LinePathRelativeAnimation();
        }

        public this()
        {
        }
    

        public static LinePathAnimation getInstance()
        {
        return LinePathRelativeAnimation.instanceC;
        }
    

        public override void paint(Graphics graphics, GPoint point, GPoint nextPoint, Layer tiledLayer)
        {
        graphics.drawLine(nextPoint.getX() - tiledLayer.getXP(), nextPoint.getY() - tiledLayer.getYP(), point.getX() - tiledLayer.getXP(), point.getY() - tiledLayer.getYP());
        }
    }
}

