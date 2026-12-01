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

    public class VectorBaseRotationAnimation : RotationAnimation, VectorAnimationInterface
    {
        public int32[][][] currentPoints;

        public void jfields_VectorBaseRotationAnimation()
        {
            this.currentPoints = NullUtil.getInstance().NULL_INT_ARRAY_ARRAY_ARRAY;
        }
    

        public this(AngleInfo angleInfo, int32[][][] currentPoints, BasicColor basicColor, AnimationBehavior animationBehavior) : base(angleInfo, CircularIndexUtil.createInstance(360 / angleInfo.getAngleIncrementInfo().getAngleIncrement()), animationBehavior)
        {
            this.jfields_VectorBaseRotationAnimation();
        
        this.setPoints(currentPoints);
        this.setBasicColorP(basicColor);
        }
    

        public override int32 getAnimationSize()
        {
        return this.getSize();
        }
    

        public override int32 getFrame()
        {
        return this.circularIndexUtil.getIndex();
        }
    

        public override void setFrame(int32 index)
        {
        this.circularIndexUtil.setIndex(index);
        }
    

        public override void nextFrame()
        {
        this.circularIndexUtil.next();
        }
    

        public override void previousFrame()
        {
        this.circularIndexUtil.previous();
        }
    

        public override int32 getSize()
        {
        return ((int32)this.currentPoints.Count);
        }
    

        public override void setSequence(int32[] sequence)
        {
        }
    

        public override int32[] getSequence()
        {
        return PrimitiveIntUtil.getArrayInstance();
        }
    

        public override void paintXY(Graphics graphics, int32 x, int32 y)
        {
        this.basicSetColorUtil.setBasicColorP(graphics, this.basicColor);
        {
            int32 nextPointX = 0;
            int32 nextPointY = 0;
            int32[] nextPoint = null;
            int32[] point = null;
            int32[][] currentPointsFrame = this.currentPoints[this.circularIndexUtil.getIndex()];
            int32 size = ((int32)currentPointsFrame.Count);
            int32 index = size - 2;
            while ((--index) >= 0)
            {
                nextPoint = currentPointsFrame[index];
                point = currentPointsFrame[index + 1];
                nextPointX = nextPoint[0];
                nextPointY = nextPoint[1];
                if (nextPointX != 1000)
                {
                    graphics.drawLine(point[0] + x, point[1] + y, nextPointX + x, nextPointY + y);
                }
                else
                {
                    index--;
                }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "paintVectors", e);
        }
        }
    

        public virtual int32[][] getPoints(int32 frame)
        {
        return this.currentPoints[frame];
        }
    

        public virtual void setPoints(int32[][][] currentPoints)
        {
        this.currentPoints = currentPoints;
        this.circularIndexUtil = CircularIndexUtil.createInstance(((int32)this.currentPoints.Count));
        }
    

        public override BasicColor getBasicColorP()
        {
        return base.getBasicColorP();
        }
    

        public override void setBasicColorP(BasicColor basicColor)
        {
        base.setBasicColorP(basicColor);
        }
    }
}

