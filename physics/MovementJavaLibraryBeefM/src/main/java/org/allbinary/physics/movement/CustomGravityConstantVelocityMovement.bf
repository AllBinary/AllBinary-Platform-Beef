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

    public class CustomGravityConstantVelocityMovement : BasicConstantVelocityMovement
    {
        public int32 customGravity;
        public GravityUtil gravityUtil;

        public void jfields_CustomGravityConstantVelocityMovement()
        {
            this.gravityUtil = GravityUtil.getInstance();
        }
    

        public this(BasicDecimal speedBasicDecimal, int32 customGravity) : base(speedBasicDecimal, new VelocityProperties(((int32)(speedBasicDecimal.getUnscaled())), ((int32)(speedBasicDecimal.getUnscaled()))))
        {
            this.jfields_CustomGravityConstantVelocityMovement();
        
        this.customGravity = customGravity;
        }
    

        public override void process(AllBinaryGameLayer layer)
        {
        base.process(layer);
        this.gravityUtil.process(this.getVelocityProperties(), this.customGravity);
        VelocityProperties velocityProperties = ((VelocityProperties)(Object)(this.getVelocityProperties()));
        velocityProperties.limitMaxYForwardVelocity();
        }
    }
}

