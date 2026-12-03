// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

    public class J2SEMath
    {
        public static J2SEMath instance;

        static this()
        {
            J2SEMath.instance = new J2SEMath();
        }

        public this()
        {
        }
    

        public static J2SEMath getInstance()
        {
        return J2SEMath.instance;
        }
    

        public virtual int32 round(float value)
        {
        return JMath.round(value);
        }
    

        public virtual float abs(float value)
        {
        return (((value < 0)) ? (-((value))) : (value));
        }
    

        public virtual double absdouble(double value)
        {
        return (((value < 0)) ? (-((value))) : (value));
        }
    }
}

