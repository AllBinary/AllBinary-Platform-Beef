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

    public class PointsUtil
    {
        public static PointsUtil instance;

        static this()
        {
            PointsUtil.instance = new PointsUtil();
        }

        public this()
        {
        }
    

        public static PointsUtil getInstance()
        {
        return PointsUtil.instance;
        }
    

        public virtual int32[][][] adjustXY(int32[][][] points, int32 x, int32 y)
        {
        int32 size = ((int32)points.Count);
        int32[][][] newPoints = JR.newArray3<int32>(size, 0, 0);
        for (int32 index = 0; index < size; index++)
        {
            int32 size2 = ((int32)points[index].Count);
            newPoints[index] = JR.newArray2<int32>(size2, 2);
            for (int32 index2 = 0; index2 < size2; index2++)
            {
                if (points[index][index2][0] != 1000)
                {
                    newPoints[index][index2][0] = points[index][index2][0] + x;
                    newPoints[index][index2][1] = points[index][index2][1] + y;
                }
                else
                {
                    newPoints[index][index2][0] = 1000;
                    newPoints[index][index2][1] = 1000;
                }
            }
        }
        return newPoints;
        }
    

        public virtual int32[][] adjust(int32[][] points, int32 both)
        {
        return this.adjust(points, both, both);
        }
    

        public virtual int32[][] adjust(int32[][] points, int32 x, int32 y)
        {
        int32[][] newPoints = JR.newArray2<int32>(((int32)points.Count), 2);
        for (int32 index2 = 0; index2 < ((int32)points.Count); index2++)
        {
            if (points[index2][0] != 1000)
            {
                newPoints[index2][0] = points[index2][0] + x;
                newPoints[index2][1] = points[index2][1] + y;
            }
            else
            {
                newPoints[index2][0] = 1000;
                newPoints[index2][1] = 1000;
            }
        }
        return newPoints;
        }
    }
}

