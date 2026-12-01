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

    public class XYOscillateVelocityMovement : BasicConstantVelocityMovement
    {
        public int32 oscillateMin;
        public int32 oscillateMax;
        public int32 oscillate;
        public bool oscillatePositive;
    

        public this(BasicDecimal speedBasicDecimal, int32 oscillateMin, int32 oscillateMax) : base(speedBasicDecimal, new VelocityProperties(((int32)(speedBasicDecimal.getUnscaled())), ((int32)(speedBasicDecimal.getUnscaled()))))
        {
        
        this.oscillateMin = oscillateMin;
        this.oscillateMax = oscillateMax;
        }
    

        public override void process(AllBinaryGameLayer layer)
        {
        base.process(layer);
        if (this.oscillate < this.oscillateMin)
        {
            this.oscillatePositive = true;
            this.getVelocityProperties().getVelocityYBasicDecimalP().addint(3000);
        }
        else if (this.oscillate > this.oscillateMax)
        {
            this.oscillatePositive = false;
            this.getVelocityProperties().getVelocityYBasicDecimalP().subtractint(3000);
        }
        if (this.oscillatePositive)
        {
            this.oscillate++;
            this.getVelocityProperties().getVelocityXBasicDecimalP().addint(5000);
        }
        else
        {
            this.oscillate--;
            this.getVelocityProperties().getVelocityXBasicDecimalP().subtractint(5000);
        }
        }
    }
}

