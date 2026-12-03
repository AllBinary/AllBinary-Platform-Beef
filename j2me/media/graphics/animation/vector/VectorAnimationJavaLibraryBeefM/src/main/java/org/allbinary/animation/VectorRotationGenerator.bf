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

    public class VectorRotationGenerator
    {
        public LogUtil logUtil;
        public VectorAnimationUtil vectorAnimationUtil;
        public AngleFactory angleFactory;
        public static VectorRotationGenerator instance;

        static this()
        {
            VectorRotationGenerator.instance = new VectorRotationGenerator();
        }

        public void jfields_VectorRotationGenerator()
        {
            this.logUtil = LogUtil.getInstance();
            this.vectorAnimationUtil = VectorAnimationUtil.getInstance();
            this.angleFactory = AngleFactory.getInstance();
        }
    

        public static VectorRotationGenerator getInstance()
        {
        return VectorRotationGenerator.instance;
        }
    

        public this()
        {
            this.jfields_VectorRotationGenerator();
        }
    

        public virtual int32[][][] getInstance(VectorInfo vectorRotationInfo)
        {
        return this.getInstanceFrames(vectorRotationInfo.getWidth(), vectorRotationInfo.getHeight(), vectorRotationInfo.getPoints(), vectorRotationInfo.getTotalFrames());
        }
    

        public virtual int32[][][] getInstanceFrames(int32 width, int32 height, int32[][] points, int32 frames)
        {
        {
            int16 totalAngle = this.angleFactory.TOTAL_ANGLE;
            int32 angleIncrement = totalAngle / frames;
            BasicArrayList pointsBasicArrayList = new BasicArrayListS(totalAngle / angleIncrement);
            BasicArrayList pointBasicArrayList = new BasicArrayListS(((int32)points.Count));
            PointFactory pointFactory = PointFactory.getInstance();
            int32 size = ((int32)points.Count);
            for (int32 index = 0; index < size; index++)
            {
                pointBasicArrayList.add(pointFactory.createXY(points[index][0], points[index][1]));
            }
            int32 index = 0;
            while (index < totalAngle)
            {
                pointsBasicArrayList.add(this.getListAtAngle(width, height, pointBasicArrayList, this.angleFactory.getAt(index)));
                index += angleIncrement;
            }
            int32[][][] newPoints = this.vectorAnimationUtil.toAnimationArrayFromListOfPointListWithPointsPerFrame(pointsBasicArrayList, pointBasicArrayList.size());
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
    

        public virtual BasicArrayList getListAtAngle(int32 width, int32 height, BasicArrayList pointBasicArrayList, Angle angle)
        {
        BasicGraphicsPipeline graphicsPipe = new BasicGraphicsPipeline(pointBasicArrayList);
        graphicsPipe.createMatrix();
        graphicsPipe.translate(-(((width >> 1))), -(((height >> 1))));
        graphicsPipe.rotateToAngle(angle);
        graphicsPipe.translate((width >> 1), (height >> 1));
        return graphicsPipe.getMatrix();
        }
    }
}

