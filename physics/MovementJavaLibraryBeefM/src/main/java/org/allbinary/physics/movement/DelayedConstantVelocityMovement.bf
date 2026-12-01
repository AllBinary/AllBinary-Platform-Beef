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

    public class DelayedConstantVelocityMovement : BasicConstantVelocityMovement
    {
        public TimeDelayHelper timeDelayHelper;

        public void jfields_DelayedConstantVelocityMovement()
        {
            this.timeDelayHelper = new TimeDelayHelper(60);
        }
    

        public this(BasicDecimal basicDecimal, BasicVelocityProperties velocityProperties) : base(basicDecimal, velocityProperties)
        {
            this.jfields_DelayedConstantVelocityMovement();
        
        }
    

        public override void init(BasicDecimal speedBasicDecimal, int32 angle, int32 otherAngle)
        {
        }
    

        public override void process(AllBinaryGameLayer layer)
        {
        if (this.timeDelayHelper.isTime(GameTickTimeDelayHelperFactory.getInstance().startTime))
        {
            base.process(layer);
        }
        }
    }
}

