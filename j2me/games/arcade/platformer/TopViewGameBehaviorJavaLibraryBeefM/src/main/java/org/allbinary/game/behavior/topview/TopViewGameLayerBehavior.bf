// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class TopViewGameLayerBehavior : GameLayerBehavior
    {
        public int32 maxGravityActionIndex;
        public bool isJumpAction;
        public bool isJumpOver;
        public bool isFallingWithoutJumpAttempt;
        public int32 gravityActionIndex;

        public void jfields_TopViewGameLayerBehavior()
        {
            this.isJumpAction = true;
            this.isJumpOver = false;
            this.isFallingWithoutJumpAttempt = false;
            this.gravityActionIndex = 0;
        }
    

        public this(int32 maxGravityActionIndex)
        {
            this.jfields_TopViewGameLayerBehavior();
        this.maxGravityActionIndex = maxGravityActionIndex;
        }
    

        public virtual void gravity()
        {
        if (this.gravityActionIndex == 0)
        {
            this.gravityActionIndex++;
            this.isFallingWithoutJumpAttempt = true;
        }
        }
    

        public virtual void land(VelocityProperties velocityProperties)
        {
        velocityProperties.getVelocityYBasicDecimalP().setint(0);
        this.landReset();
        }
    

        public virtual void landReset()
        {
        this.gravityActionIndex = 0;
        this.isFallingWithoutJumpAttempt = false;
        this.isJumpAction = true;
        this.isJumpOver = false;
        }
    

        public virtual void up(VelocityProperties velocityProperties, BasicAccelerationProperties acceleration, InitialJumpBehavior jumpBehavior, int32 accelerationMultiplier)
        {
        if (!(this.isJumpOver))
        {
            if (this.gravityActionIndex < this.maxGravityActionIndex)
            {
                int32 acceleration2 = (-((acceleration.getForward()))) * accelerationMultiplier;
                velocityProperties.getVelocityYBasicDecimalP().addint(acceleration2);
                velocityProperties.limitXYToForwardAndReverseMaxVelocity();
                this.gravityActionIndex++;
            }
            else
            {
            }
        }
        else
        {
        }
        if (this.isJumpAction)
        {
            jumpBehavior.process();
            this.isJumpAction = false;
        }
        }
    

        public virtual void inputFrames(VelocityProperties velocityProperties)
        {
        if ((this.gravityActionIndex > 0) && (velocityProperties.getVelocityYBasicDecimalP().getUnscaled() > 0))
        {
            this.isJumpOver = true;
        }
        }
    }
}

