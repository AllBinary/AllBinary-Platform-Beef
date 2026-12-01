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

    public class LinePathAnimation
    {
        public static LinePathAnimation instance;

        static this()
        {
            LinePathAnimation.instance = new LinePathAnimation();
        }

        public this()
        {
        }
    

        public static LinePathAnimation getInstance()
        {
        return LinePathAnimation.instance;
        }
    

        public virtual void paint(Graphics graphics, GPoint point, GPoint nextPoint, Layer tiledLayer)
        {
        graphics.drawLine(nextPoint.getX(), nextPoint.getY(), point.getX(), point.getY());
        }
    }
}

