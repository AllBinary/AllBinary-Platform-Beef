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

    public class PointHelper
    {
        public const double two = 2;
    

        public this()
        {
        }
    

        public static Point getCenterPoint(Rectangle rectangle)
        {
        double x = rectangle.getX() + (rectangle.getWidth() / PointHelper.two);
        double y = rectangle.getY() + (rectangle.getHeight() / PointHelper.two);
        return PointFactory.getInstance(JR.d2i(x), JR.d2i(y));
        }
    }
}

