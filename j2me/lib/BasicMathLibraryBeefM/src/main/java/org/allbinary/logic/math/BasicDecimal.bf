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

    public class BasicDecimal
    {
        public int64 units;
        public int32 scaled;
        public int32 factor;
        public int32 factorValue;
        public static BasicDecimal ZERO_BIGDECIMAL;

        static this()
        {
            BasicDecimal.ZERO_BIGDECIMAL = new BasicDecimal(0);
        }

        public void jfields_BasicDecimal()
        {
            this.factor = ScaleFactorFactory.getInstance().DEFAULT_SCALE_FACTOR;
            this.factorValue = ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE;
        }
    

        public static BasicDecimal createBigDecimal(BasicDecimal bigDecimal)
        {
        return new BasicDecimal(bigDecimal.getUnscaled());
        }
    

        public this(int64 units)
        {
            this.jfields_BasicDecimal();
        this.units = units;
        this.updateScaled();
        }
    

        public virtual void setint(int32 value)
        {
        this.units = ((int64)(value));
        this.updateScaled();
        }
    

        public virtual void setlong(int64 value)
        {
        this.units = value;
        this.updateScaled();
        }
    

        public virtual void set(BasicDecimal bigDecimal)
        {
        this.units = bigDecimal.getUnscaled();
        this.updateScaled();
        }
    

        public virtual void addint(int32 value)
        {
        this.units = this.units + value;
        this.updateScaled();
        }
    

        public virtual void addlong(int64 value)
        {
        this.units = this.units + value;
        this.updateScaled();
        }
    

        public virtual void add(BasicDecimal bigDecimal)
        {
        this.units = this.units + bigDecimal.getUnscaled();
        this.updateScaled();
        }
    

        public virtual void subtractint(int32 value)
        {
        this.units = this.units - value;
        this.updateScaled();
        }
    

        public virtual void subtractlong(int64 value)
        {
        this.units = this.units - value;
        this.updateScaled();
        }
    

        public virtual void subtract(BasicDecimal bigDecimal)
        {
        this.units = this.units - bigDecimal.getUnscaled();
        this.updateScaled();
        }
    

        public virtual void multiplyint(int32 value)
        {
        this.units = this.units * value;
        this.updateScaled();
        }
    

        public virtual void multiplylong(int64 value)
        {
        this.units = this.units * value;
        this.updateScaled();
        }
    

        public virtual void multiply(BasicDecimal bigDecimal)
        {
        this.units = this.units * bigDecimal.getUnscaled();
        this.updateScaled();
        }
    

        public virtual void divideint(int32 value)
        {
        this.units = this.units / value;
        this.updateScaled();
        }
    

        public virtual void dividelong(int64 value)
        {
        this.units = this.units / value;
        this.updateScaled();
        }
    

        public virtual void divide(BasicDecimal bigDecimal)
        {
        this.units = this.units / bigDecimal.getUnscaled();
        this.updateScaled();
        }
    

        public virtual int64 getUnscaled()
        {
        return this.units;
        }
    

        public void updateScaled()
        {
        this.scaled = ((int32)((this.units / this.factorValue)));
        }
    

        public virtual int32 getScaled()
        {
        return this.scaled;
        }
    

        public override String toString()
        {
        return JLong.toString(this.units);
        }
    

        public virtual int32 getScaledFactor()
        {
        return this.factor;
        }
    

        public virtual int32 getScaledFactorValue()
        {
        return this.factorValue;
        }
    }
}

