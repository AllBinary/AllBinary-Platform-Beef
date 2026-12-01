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

    public class FrameUtil
    {
        public static FrameUtil instance;

        static this()
        {
            FrameUtil.instance = new FrameUtil();
        }
    

        public static FrameUtil getInstance()
        {
        return FrameUtil.instance;
        }
    

        public this()
        {
        }
    

        public virtual int32 getFrameForAngle(int16 angle, int32 angleIncrement)
        {
        return this.adjustAngleToFrameAngle(((int32)(angle))) / angleIncrement;
        }
    

        public virtual int32 getFrameAngle(int32 frame, int32 angleIncrement)
        {
        int32 frameAngle = (angleIncrement * frame) - 90;
        return this.adjustAngleToFrameAngle(frameAngle);
        }
    

        public virtual int32 adjustAngleToFrameAngle(int32 currentAngle)
        {
            var currentAngle = currentAngle;
        AngleFactory angleFactory = AngleFactory.getInstance();
        if (currentAngle > 359)
        {
            currentAngle = (currentAngle - angleFactory.TOTAL_ANGLE);
            while (currentAngle > 359)
            {
                currentAngle = (currentAngle - angleFactory.TOTAL_ANGLE);
            }
        }
        if (currentAngle < 0)
        {
            currentAngle = (currentAngle + angleFactory.TOTAL_ANGLE);
            while (currentAngle < 0)
            {
                currentAngle = (currentAngle + angleFactory.TOTAL_ANGLE);
            }
        }
        return currentAngle;
        }
    }
}

