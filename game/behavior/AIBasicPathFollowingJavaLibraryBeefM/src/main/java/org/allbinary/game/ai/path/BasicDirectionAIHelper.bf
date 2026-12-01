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

    public class BasicDirectionAIHelper
    {
        public String name;
        public AngleInfo angleInfo;
    

        public this(String name, AngleInfo angleInfo)
        {
        this.name = name;
        this.angleInfo = angleInfo;
        }
    

        public int32 turnAI(int32 frame)
        {
        int32 keyDirection = -1;
        int32 directionAngle = this.angleInfo.getAngleIncrementInfo().getFrameAngle(frame);
        int16 angle = this.angleInfo.getAngle();
        int32 degrees = JMath.abs(directionAngle - angle);
        if (degrees < 180)
        {
            if (angle > directionAngle)
            {
                keyDirection = Canvas.LEFT;
            }
            else if (angle < directionAngle)
            {
                keyDirection = Canvas.RIGHT;
            }
        }
        else
        {
            if (angle > directionAngle)
            {
                keyDirection = Canvas.RIGHT;
            }
            else if (angle < directionAngle)
            {
                keyDirection = Canvas.LEFT;
            }
        }
        return keyDirection;
        }
    

        public int32 getAIKeyPressed(Object frame)
        {
        int16 angle = ((int16)(this.angleInfo.getAngleIncrementInfo().getFrameAngle(JR.intValue(frame))));
        if (this.angleInfo.getAngle() != angle)
        {
            return this.turnAI(JR.intValue(frame));
        }
        else
        {
            return Canvas.UP;
        }
        }
    

        public virtual int32 getAIKeyPressedFromDirection(Direction geographicMapDirectionData)
        {
        int32 keyDirection = -1;
        AngleIncrementInfo angleIncrementInfo = this.angleInfo.getAngleIncrementInfo();
        DirectionFactory directionFactory = DirectionFactory.getInstance();
        if (JR.same(geographicMapDirectionData, directionFactory.DOWN))
        {
            keyDirection = this.getAIKeyPressed(angleIncrementInfo.DOWN_FRAME);
        }
        else if (JR.same(geographicMapDirectionData, directionFactory.UP))
        {
            keyDirection = this.getAIKeyPressed(angleIncrementInfo.UP_FRAME);
        }
        else if (JR.same(geographicMapDirectionData, directionFactory.LEFT))
        {
            keyDirection = this.getAIKeyPressed(angleIncrementInfo.LEFT_FRAME);
        }
        else if (JR.same(geographicMapDirectionData, directionFactory.RIGHT))
        {
            keyDirection = this.getAIKeyPressed(angleIncrementInfo.RIGHT_FRAME);
        }
        return keyDirection;
        }
    

        public virtual AngleInfo getAngleInfoP()
        {
        return this.angleInfo;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    }
}

