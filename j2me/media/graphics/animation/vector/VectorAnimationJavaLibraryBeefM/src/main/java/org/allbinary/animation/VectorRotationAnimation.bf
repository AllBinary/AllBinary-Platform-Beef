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

    public class VectorRotationAnimation : VectorBaseRotationAnimation
    {
    

        public this(int32[][][] currentPoints, BasicColor basicColor, AnimationBehavior animationBehavior) : base(AngleInfo.getInstance(((int16)((AngleFactory.getInstance().TOTAL_ANGLE / ((int32)currentPoints.Count))))), currentPoints, basicColor, animationBehavior)
        {
        
        this.angleInfo.adjustAngle(this.getFrame());
        }
    

        public override void setFrameByDirection(Direction direction)
        {
        Angle angle = this.directionUtil.getFrameAngle(direction);
        this.adjustFrameToAngle(angle);
        }
    

        public override void setFrameToAngle(Angle angle)
        {
        this.adjustFrameToAngle(angle);
        }
    

        public override void setFrame(int32 index)
        {
        base.setFrame(index);
        this.angleInfo.adjustAngle(this.getFrame());
        }
    

        public override void adjustFrame(int16 newAngle)
        {
        this.setFrame(this.frameUtil.getFrameForAngle(newAngle, ((int32)(this.angleInfo.getAngleIncrementInfo().getAngleIncrement()))));
        }
    

        public override void adjustFrameToAngle(Angle newAngle)
        {
        this.adjustFrame(newAngle.getValue());
        }
    }
}

