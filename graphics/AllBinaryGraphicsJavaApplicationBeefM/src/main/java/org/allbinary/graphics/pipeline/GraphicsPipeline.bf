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

    public class GraphicsPipeline : BasicGraphicsPipeline
    {
    

        public this(BasicArrayList points) : base(points)
        {
        
        }
    

        public virtual void rotateTheta(double aTheta)
        {
        BasicArrayList newVector = new BasicArrayListD();
        int32 size = this.pointBasicArrayList.size();
        for (int32 index = 0; index < size; index++)
        {
            GPoint secondPoint = ((GPoint)(Object)(this.pointBasicArrayList.get(index)));
            double secondX = (secondPoint.getX() * JMath.cos(aTheta)) - (secondPoint.getY() * JMath.sin(aTheta));
            double secondY = (secondPoint.getX() * JMath.sin(aTheta)) + (secondPoint.getY() * JMath.cos(aTheta));
            GPoint point = PointFactory.getInstance().createXY((JR.d2i(secondX)), (JR.d2i(secondY)));
            newVector.add(point);
        }
        this.pointBasicArrayList = newVector;
        }
    }
}

