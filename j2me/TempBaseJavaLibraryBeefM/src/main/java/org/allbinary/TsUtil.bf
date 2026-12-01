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

    public class TsUtil
    {
        public static TsUtil instance;

        static this()
        {
            TsUtil.instance = new TsUtil();
        }

        public this()
        {
        }
    

        public static TsUtil getInstance()
        {
        return TsUtil.instance;
        }
    

        public virtual double longBitsToDouble(int64 bits)
        {
        return JDouble.longBitsToDouble(bits);
        }
    

        public virtual float intBitsToFloat(int32 bits)
        {
        return JFloat.intBitsToFloat(bits);
        }
    

        public virtual int32 hashCode(Object anyType)
        {
        return JR.hashCode(anyType);
        }
    

        public virtual void waitFor(Object any, int64 timeoutMillis)
        {
        Object anyType = ((Object)(any));
        JR.wait(anyType, timeoutMillis);
        }
    

        public virtual int32 compareTo(String a, String b)
        {
        return JString.compareTo(a, b);
        }
    }
}

