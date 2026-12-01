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

    public class ConstantVelocityNotifyViewChangeMovement : Movement
    {
        public BasicVelocityProperties basicVelocityProperties;
        public BasicDecimal speedBasicDecimal;
        public AxisMathVectorUtil axisMathVectorUtil;

        public void jfields_ConstantVelocityNotifyViewChangeMovement()
        {
            this.axisMathVectorUtil = AxisMathVectorUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_ConstantVelocityNotifyViewChangeMovement();
        this.speedBasicDecimal = BasicDecimal.ZERO_BIGDECIMAL;
        this.basicVelocityProperties = new BasicVelocityProperties();
        }
    

        public override void init(BasicDecimal speedBasicDecimal, int32 angle, int32 otherAngle)
        {
        this.speedBasicDecimal = speedBasicDecimal;
        AngleFactory angleFactory = AngleFactory.getInstance();
        this.basicVelocityProperties.setVelocityWithBigDecimal(speedBasicDecimal, angleFactory.getAt(angle), angleFactory.getAt(otherAngle));
        }
    

        public virtual void moveOutsideRadius(AllBinaryLayer layer, int64 radius, int32 angle, int32 otherAngle)
        {
        int32 scaleFactorValue = this.speedBasicDecimal.getScaledFactorValue();
        int32 xVector = ((int32)((this.axisMathVectorUtil.calculateX(radius, angle) / scaleFactorValue)));
        int32 yVector = ((int32)((this.axisMathVectorUtil.calculateY(radius, angle) / scaleFactorValue)));
        int32 zVector = ((int32)((this.axisMathVectorUtil.calculateZ(radius, otherAngle) / scaleFactorValue)));
        layer.moveDXYZ(xVector, yVector, zVector);
        }
    

        public override void process(AllBinaryGameLayer layer)
        {
        int32 x = this.basicVelocityProperties.getVelocityXBasicDecimalP().getScaled();
        int32 y = this.basicVelocityProperties.getVelocityYBasicDecimalP().getScaled();
        int32 z = this.basicVelocityProperties.getVelocityZBasicDecimalP().getScaled();
        layer.moveDXYZ(x, y, z);
        if (((x != 0) || (y != 0)) || (z != 0))
        {
            layer.onViewPositionChangeEvent();
        }
        }
    

        public override void stop()
        {
        this.basicVelocityProperties.zero();
        }
    }
}

