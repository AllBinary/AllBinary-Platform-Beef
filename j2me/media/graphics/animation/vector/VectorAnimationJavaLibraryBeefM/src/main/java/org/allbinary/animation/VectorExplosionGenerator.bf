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

    public class VectorExplosionGenerator
    {
        public VectorExplosionType RANDOM;
        public VectorExplosionType ROTATION;
        public VectorAnimationUtil vectorAnimationUtil;
        public RandomRotationFactory randomRotationFactory;
        public static VectorExplosionGenerator instance;

        static this()
        {
            VectorExplosionGenerator.instance = new VectorExplosionGenerator();
        }

        public void jfields_VectorExplosionGenerator()
        {
            this.RANDOM = new VectorExplosionType();
            this.ROTATION = new VectorExplosionType();
            this.vectorAnimationUtil = VectorAnimationUtil.getInstance();
            this.randomRotationFactory = RandomRotationFactory.getInstance();
        }
    

        public static VectorExplosionGenerator getInstance()
        {
        return VectorExplosionGenerator.instance;
        }
    

        public this()
        {
            this.jfields_VectorExplosionGenerator();
        }
    

        public virtual BasicArrayList createList(BasicArrayList list, int32 howMuch, VectorExplosionType type)
        {
        GPoint point = null;
        int32 size = list.size();
        int32[][] points = JR.newArray2<int32>(size, 2);
        for (int32 index = 0; index < size; index++)
        {
            point = ((GPoint)(Object)(list.objectArray[index]));
            points[index][0] = point.getX();
            points[index][1] = point.getY();
        }
        return this.createListFromPoints(list, points, howMuch, type);
        }
    

        public virtual int32[][][] getInstance(int32[][] points, int32 howMuch, VectorExplosionType type)
        {
        BasicArrayList pointsBasicArrayList = this.getInstanceStartFrame(points, howMuch, type, true);
        BasicArrayList tempBasicArrayList = ((BasicArrayList)(Object)(pointsBasicArrayList.objectArray[0]));
        int32[][][] newPoints = this.vectorAnimationUtil.toAnimationArrayFromListOfPointListWithPointsPerFrame(pointsBasicArrayList, tempBasicArrayList.size());
        return newPoints;
        }
    

        public virtual BasicArrayList getInstanceStartFrame(int32[][] points, int32 howMuch, VectorExplosionType type, bool startFrame)
        {
        {
            BasicArrayList pointsBasicArrayList = new BasicArrayListS(howMuch);
            pointsBasicArrayList.add(this.createPointsBasicArrayList(points));
            int32 frameIndex = 0;
            BasicArrayList tempBasicArrayList = null;
            BasicArrayList pointBasicArrayList = null;
            while (frameIndex < howMuch)
            {
                tempBasicArrayList = ((BasicArrayList)(Object)(pointsBasicArrayList.objectArray[frameIndex]));
                pointBasicArrayList = this.createListFromPoints(tempBasicArrayList, points, howMuch, type);
                pointsBasicArrayList.add(pointBasicArrayList);
                frameIndex++;
            }
            if (!(startFrame))
            {
                pointsBasicArrayList.removeAt(0);
            }
            return pointsBasicArrayList;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        }
    

        public BasicArrayList createListFromPoints(BasicArrayList tempBasicArrayList, int32[][] points, int32 howMuch, VectorExplosionType type)
        {
        int32 index = 0;
        BasicArrayList pointBasicArrayList = new BasicArrayListD();
        BasicArrayList sectionBasicArrayList = null;
        while (index < ((int32)points.Count))
        {
            sectionBasicArrayList = new BasicArrayListD();
            while (points[index][0] != 1000)
            {
                sectionBasicArrayList.add(tempBasicArrayList.objectArray[index]);
                index++;
                if (index >= ((int32)points.Count))
                {
                    break;
                }
            }
            sectionBasicArrayList = RandomTranslation.getInstance(sectionBasicArrayList, howMuch);
            if (JR.same(type, this.ROTATION))
            {
                sectionBasicArrayList = this.randomRotationFactory.getInstanceList(sectionBasicArrayList, howMuch);
            }
            int32 size = sectionBasicArrayList.size();
            for (int32 index2 = 0; index2 < size; index2++)
            {
                pointBasicArrayList.add(sectionBasicArrayList.objectArray[index2]);
            }
            if (index >= ((int32)points.Count))
            {
                break;
            }
            else if (points[index][0] == 1000)
            {
                pointBasicArrayList.add(tempBasicArrayList.objectArray[index]);
                index++;
            }
        }
        return pointBasicArrayList;
        }
    

        public BasicArrayList createPointsBasicArrayList(int32[][] points)
        {
        if (((int32)points.Count) == 0)
        {
            { JR.Throw(new JException("Not Points Provided")); return default; }
        }
        BasicArrayList firstPointBasicArrayList = new BasicArrayListS(((int32)points.Count));
        PointFactory pointFactory = PointFactory.getInstance();
        for (int32 index = 0; index < ((int32)points.Count); index++)
        {
            firstPointBasicArrayList.add(pointFactory.createXY(points[index][0], points[index][1]));
        }
        return firstPointBasicArrayList;
        }
    }
}

