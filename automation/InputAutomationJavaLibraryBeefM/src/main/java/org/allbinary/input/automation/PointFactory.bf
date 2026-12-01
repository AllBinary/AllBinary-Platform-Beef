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

    public class PointFactory
    {
        public static Point[][] pointArray;

        static this()
        {
            PointFactory.pointArray = JR.newArray2<Point>(3000, 3000);
        }
    

        public this()
        {
        }
    

        public static Point getInstance(int32 x, int32 y)
        {
        Point point = PointFactory.pointArray[x][y];
        if (point == null)
        {
            PointFactory.pointArray[x][y] = new Point(x, y);
            point = PointFactory.pointArray[x][y];
        }
        return point;
        }
    }
}

