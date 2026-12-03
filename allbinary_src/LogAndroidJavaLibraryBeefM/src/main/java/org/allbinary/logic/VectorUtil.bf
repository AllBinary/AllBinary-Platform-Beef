// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2026 AllBinary 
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

    public class VectorUtil
    {
        public static VectorUtil instance;

        static this()
        {
            VectorUtil.instance = new VectorUtil();
        }

        public this()
        {
        }
    

        public static VectorUtil getInstance()
        {
        return VectorUtil.instance;
        }
    

        public virtual int32 getSize(Object anyType)
        {
        Vector vector = ((Vector)(Object)(anyType));
        return vector.size();
        }
    

        public virtual Object elementAt(Object anyType, int32 index)
        {
        Vector vector = ((Vector)(Object)(anyType));
        return vector.elementAt(index);
        }
    }
}

