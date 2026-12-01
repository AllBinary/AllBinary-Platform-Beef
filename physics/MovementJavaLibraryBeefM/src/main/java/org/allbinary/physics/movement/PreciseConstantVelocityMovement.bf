// Generated Code Do Not Modify
namespace AllBinary
{

    public class PreciseConstantVelocityMovement : BasicConstantVelocityMovement
    {
        public int32 accumulatedX;
        public int32 accumulatedY;
        public int32 accumulatedZ;
        public int32 factorValue;

        public void jfields_PreciseConstantVelocityMovement()
        {
            this.factorValue = ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE;
        }
    

        public this(BasicDecimal basicDecimal, BasicVelocityProperties velocityProperties) : base(basicDecimal, velocityProperties)
        {
            this.jfields_PreciseConstantVelocityMovement();
        
        }
    

        public override void init(BasicDecimal speedBasicDecimal, int32 angle, int32 otherAngle)
        {
        }
    

        public override void process(AllBinaryGameLayer layer)
        {
        MathUtil mathUtil = MathUtil.getInstance();
        BasicVelocityProperties velocityProperties = this.getVelocityProperties();
        this.accumulatedX = ((int32)((this.accumulatedX + velocityProperties.getVelocityXBasicDecimalP().getUnscaled())));
        this.accumulatedY = ((int32)((this.accumulatedY + velocityProperties.getVelocityYBasicDecimalP().getUnscaled())));
        this.accumulatedZ = ((int32)((this.accumulatedZ + velocityProperties.getVelocityZBasicDecimalP().getUnscaled())));
        layer.moveDXYZ(this.accumulatedX / this.factorValue, this.accumulatedY / this.factorValue, this.accumulatedZ / this.factorValue);
        if (mathUtil.abs(this.accumulatedX) > this.factorValue)
        {
            this.accumulatedX = 0;
        }
        if (mathUtil.abs(this.accumulatedY) > this.factorValue)
        {
            this.accumulatedY = 0;
        }
        if (mathUtil.abs(this.accumulatedZ) > this.factorValue)
        {
            this.accumulatedZ = 0;
        }
        }
    }
}

