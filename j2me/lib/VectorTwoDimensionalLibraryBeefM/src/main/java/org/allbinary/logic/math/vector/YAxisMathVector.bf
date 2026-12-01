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

    public class YAxisMathVector : MathVector
    {
    

        public this(BasicDecimal magnitudeBasicDecimal, int32 direction) : base(magnitudeBasicDecimal, direction)
        {
        
        this.calculate();
        }
    

        public override BasicDecimal getResult()
        {
        return this.resultBasicDecimal;
        }
    

        public void calculate()
        {
        int64 result = YAxisMathVectorUtil.calculate(this.getMagnitude().getUnscaled(), this.getDirection());
        this.resultBasicDecimal = new BasicDecimal(result);
        }
    }
}

