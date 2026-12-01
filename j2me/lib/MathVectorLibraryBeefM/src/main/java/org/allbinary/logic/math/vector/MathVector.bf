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

    public class MathVector : MathVectorInterface
    {
        public BasicDecimal magnitudeBasicDecimal;
        public int32 direction;
        public BasicDecimal resultBasicDecimal;
    

        public this(BasicDecimal magnitudeBasicDecimal, int32 direction)
        {
        this.magnitudeBasicDecimal = magnitudeBasicDecimal;
        this.direction = direction;
        }
    

        public virtual BasicDecimal getMagnitude()
        {
        return this.magnitudeBasicDecimal;
        }
    

        public virtual int32 getDirection()
        {
        return this.direction;
        }
    

        public virtual BasicDecimal getResult()
        {
        return this.resultBasicDecimal;
        }
    }
}

