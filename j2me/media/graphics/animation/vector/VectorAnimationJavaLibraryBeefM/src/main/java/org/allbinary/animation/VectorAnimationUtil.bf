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

    public class VectorAnimationUtil
    {
        public static VectorAnimationUtil instance;

        static this()
        {
            VectorAnimationUtil.instance = new VectorAnimationUtil();
        }
    

        public static VectorAnimationUtil getInstance()
        {
        return VectorAnimationUtil.instance;
        }
    

        public this()
        {
        }
    

        public virtual int32[][][] toAnimationArrayFromListOfPointListWithPointsPerFrame(BasicArrayList vector, int32 pointsPerFrame)
        {
        int32 size = vector.size();
        int32[][][] points = JR.newArray3<int32>(size, pointsPerFrame, 2);
        BasicArrayList nextBasicArrayList = null;
        int32[][] framePoints = null;
        for (int32 index = 0; index < size; index++)
        {
            nextBasicArrayList = ((BasicArrayList)(Object)(vector.objectArray[index]));
            framePoints = this.toFrameArrayFromPointBasicArrayList(nextBasicArrayList);
            for (int32 pointIndex = 0; pointIndex < ((int32)framePoints.Count); pointIndex++)
            {
                points[index][pointIndex][0] = framePoints[pointIndex][0];
                points[index][pointIndex][1] = framePoints[pointIndex][1];
            }
        }
        return points;
        }
    

        public virtual int32[][][] toAnimationArrayFromListOfPointList(BasicArrayList vector)
        {
        int32 size = vector.size();
        int32[][][] points = JR.newArray3<int32>(size, 0, 0);
        BasicArrayList nextBasicArrayList = null;
        int32[][] framePoints = null;
        for (int32 index = 0; index < size; index++)
        {
            nextBasicArrayList = ((BasicArrayList)(Object)(vector.objectArray[index]));
            framePoints = this.toFrameArrayFromPointBasicArrayList(nextBasicArrayList);
            points[index] = JR.newArray2<int32>(((int32)framePoints.Count), 2);
            for (int32 pointIndex = 0; pointIndex < ((int32)framePoints.Count); pointIndex++)
            {
                points[index][pointIndex][0] = framePoints[pointIndex][0];
                points[index][pointIndex][1] = framePoints[pointIndex][1];
            }
        }
        return points;
        }
    

        public virtual int32[][] toFrameArrayFromPointBasicArrayList(BasicArrayList list)
        {
        int32[][] points = JR.newArray2<int32>(list.size(), 2);
        int32 size = list.size();
        for (int32 index = 0; index < size; index++)
        {
            GPoint nextPoint = ((GPoint)(Object)(list.objectArray[index]));
            points[index][0] = nextPoint.getX();
            points[index][1] = nextPoint.getY();
        }
        return points;
        }
    }
}

