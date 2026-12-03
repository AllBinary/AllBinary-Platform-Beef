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

    public class VectorMirrorGenerator
    {
        public LogUtil logUtil;
        public VectorAnimationUtil vectorAnimationUtil;
        public static VectorMirrorGenerator instance;

        static this()
        {
            VectorMirrorGenerator.instance = new VectorMirrorGenerator();
        }

        public void jfields_VectorMirrorGenerator()
        {
            this.logUtil = LogUtil.getInstance();
            this.vectorAnimationUtil = VectorAnimationUtil.getInstance();
        }
    

        public static VectorMirrorGenerator getInstance()
        {
        return VectorMirrorGenerator.instance;
        }
    

        public this()
        {
            this.jfields_VectorMirrorGenerator();
        }
    

        public virtual int32[][][] getInstance(int32[][][] points, int32 width)
        {
        {
            PointFactory pointFactory = PointFactory.getInstance();
            BasicArrayList pointBasicArrayList = null;
            int32[][] nextPoints = null;
            int32 size2 = 0;
            int32 size = ((int32)points.Count);
            BasicArrayList pointsBasicArrayList = new BasicArrayListS(size);
            for (int32 frame = 0; frame < size; frame++)
            {
                nextPoints = points[frame];
                size2 = ((int32)nextPoints.Count);
                pointBasicArrayList = new BasicArrayListS(size2);
                for (int32 index = 0; index < size2; index++)
                {
                    pointBasicArrayList.add(pointFactory.createXY(nextPoints[index][0], nextPoints[index][1]));
                }
                pointsBasicArrayList.add(pointBasicArrayList);
            }
            for (int32 index = 0; index < ((int32)points.Count); index++)
            {
                pointsBasicArrayList.add(this.getInstance(((BasicArrayList)(Object)(pointsBasicArrayList.objectArray[index])), width));
            }
            int32[][][] newPoints = this.vectorAnimationUtil.toAnimationArrayFromListOfPointList(pointsBasicArrayList);
            return newPoints;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            return NullUtil.getInstance().NULL_INT_ARRAY_ARRAY_ARRAY;
        }
        }
    

        public virtual BasicArrayList getInstance(BasicArrayList pointBasicArrayList, int32 width)
        {
        BasicGraphicsPipeline graphicsPipe = new BasicGraphicsPipeline(pointBasicArrayList);
        graphicsPipe.createMatrix();
        graphicsPipe.mirror(width);
        return graphicsPipe.getMatrix();
        }
    }
}

