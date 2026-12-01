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

    public class BasicGravityConstantVelocityMovement : BasicConstantVelocityMovement
    {
        public GravityUtil gravityUtil;

        public void jfields_BasicGravityConstantVelocityMovement()
        {
            this.gravityUtil = GravityUtil.getInstance();
        }
    

        public this(BasicDecimal speedBasicDecimal) : base(speedBasicDecimal, new VelocityProperties(((int32)(speedBasicDecimal.getUnscaled())), ((int32)(speedBasicDecimal.getUnscaled()))))
        {
            this.jfields_BasicGravityConstantVelocityMovement();
        
        }
    

        public override void process(AllBinaryGameLayer layer)
        {
        base.process(layer);
        this.gravityUtil.process(this.getVelocityProperties(), this.gravityUtil.GAME_GRAVITY_VELOCITY);
        }
    }
}

