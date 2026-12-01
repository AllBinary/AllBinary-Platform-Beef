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

    public class AngleIncrementInfo
    {
        public int16 angleIncrement;
        public Object DOWN_FRAME;
        public Object UP_FRAME;
        public Object LEFT_FRAME;
        public Object RIGHT_FRAME;
        public FrameUtil frameUtil;
        public const String INCREMENT = "Inc: ";

        public void jfields_AngleIncrementInfo()
        {
            this.frameUtil = FrameUtil.getInstance();
        }
    

        public this(int16 angleIncrement)
        {
            this.jfields_AngleIncrementInfo();
        this.angleIncrement = angleIncrement;
        AngleFactory angleFactory = AngleFactory.getInstance();
        SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        this.DOWN_FRAME = smallIntegerSingletonFactory.getAt(angleFactory.DOWN.getValue() / this.angleIncrement);
        this.UP_FRAME = smallIntegerSingletonFactory.getAt(((int32)(angleFactory.UP.getValue())));
        this.LEFT_FRAME = smallIntegerSingletonFactory.getAt(angleFactory.LEFT.getValue() / this.angleIncrement);
        this.RIGHT_FRAME = smallIntegerSingletonFactory.getAt(angleFactory.RIGHT.getValue() / this.angleIncrement);
        }
    

        public virtual int32 getFrameAngle(int32 frame)
        {
        return this.frameUtil.getFrameAngle(frame, ((int32)(this.angleIncrement)));
        }
    

        public virtual int16 getAngleIncrement()
        {
        return this.angleIncrement;
        }
    

        public override String toString()
        {
        return JR.toString(new StringMaker().append_(AngleIncrementInfo.INCREMENT).appendshort(this.angleIncrement));
        }
    

        public virtual int32 getClosestGeneralDirection(int16 angle)
        {
        Object closestDirection = SmallIntegerSingletonFactory.getInstance().getAt(360);
        if ((JR.intValue(this.UP_FRAME) - angle) < (JR.intValue(closestDirection) - angle))
        {
            closestDirection = this.UP_FRAME;
        }
        if ((JR.intValue(this.DOWN_FRAME) - angle) < (JR.intValue(closestDirection) - angle))
        {
            closestDirection = this.DOWN_FRAME;
        }
        if ((JR.intValue(this.LEFT_FRAME) - angle) < (JR.intValue(closestDirection) - angle))
        {
            closestDirection = this.LEFT_FRAME;
        }
        if ((JR.intValue(this.RIGHT_FRAME) - angle) < (JR.intValue(closestDirection) - angle))
        {
            closestDirection = this.RIGHT_FRAME;
        }
        return JR.intValue(closestDirection);
        }
    }
}

